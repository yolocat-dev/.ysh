plugin() {
	alias vi="e"
	alias vim="e"
	alias g="gclone"
	alias c="clear"
	alias d="cd ~/Documents"
	alias p="cd ~/Projects"
	alias h="cd ~"
	alias l="ls -AGF"
	alias q="exit"
	alias :q="exit"
	alias cna="pnpx create-next-app@latest"
	alias t="TEMP_OPT=\$(echo \"\$(tmux ls)\\nnew session\" | gum choose | sed -e \"s/\\:.*//\"); [[ \"\$TEMP_OPT\" = \"new session\" ]] && tmux new-session -s \$(gum input --placeholder \"enter session name\") || tmux switch-client -t \$TEMP_OPT || tmux a -t \$TEMP_OPT"
	alias loc="git ls-files | xargs wc -l"
	alias dc="docker compose"
	alias oc="opencode"
	alias skills="npx skills@latest"
	
	function ai() {
		gh copilot suggest --shell-out /tmp/ai.sh "$@"
		[[ -f /tmp/ai.sh ]] && . /tmp/ai.sh && rm /tmp/ai.sh || true
	}

	function cm() {
		SELECTION=$(gum filter \
			"🎨: Improve structure/format of the code" \
			"⚡: Improve performance" \
			"🔥: Remove code or files" \
			"🐛: Fix a bug" \
			"🚑: Critical hotfix" \
			"✨: Introduce new features" \
			"📝: Add or update documentation" \
			"🚀: Deploy stuff" \
			"💄: Add or update the UI and style files" \
			"🎉: Begin a project" \
			"✅: Add, update or pass tests" \
			"🔒: Fix security or privacy issues" \
			"🔐: Add or update secrets" \
			"🔖: Release/Version tags" \
			"🚨: Fix compiler/linter warnings" \
			"🚧: Work in progress" \
			"💚: Fix CI build" \
			"⬇️: Downgrade dependencies" \
			"⬆️: Upgrade dependencies" \
			"📌: Pin dependencies to specific versions" \
			"👷: Add or update CI build system" \
			"📈: Add or update analytics or tracking code" \
			"♻️: Refactor code" \
			"➕: Add a dependency" \
			"➖: Remove a dependency" \
			"🔧: Add or update configuration files" \
			"🔨: Add or update development scripts" \
			"🌐: Internationalization and localization" \
			"✏️: Fix typos" \
			"💩: Write bad code that needs to be improved" \
			"⏪: Revert changes" \
			"🔀: Merge branches" \
			"📦: Add or update compiled files or packages" \
			"👽: Update code due to external API changes" \
			"🚚: Move or rename resources (e.g. files, paths, routes)" \
			"📄: Add or update license" \
			"💥: Introduce breaking changes" \
			"🍱: Add or update assets" \
			"♿: Improve accessibility" \
			"💡: Add or update comments in source code" \
			"🍻: Write code drunkenly" \
			"💬: Add or update text and literals" \
			"🗃️: Perform database related changes" \
			"🔊: Add or update logs" \
			"🔇: Remove logs" \
			"👥: Add or update contributor(s)" \
			"🚸: Improve user experience/usability" \
			"🏗️: Make architectural changes" \
			"📱: Work on responsive design" \
			"🤡: Mock things" \
			"🥚: Add or update an easter egg" \
			"🙈: Add or update a .gitignore file" \
			"📸: Add or update snapshots" \
			"⚗️: Perform experiments" \
			"🔍: Improve SEO" \
			"🏷️: Add or update types" \
			"🌱: Add or update seed files" \
			"🚩: Add, update, or remove feature flags" \
			"🥅: Catch errors" \
			"💫: Add or update animations and transitions" \
			"🗑️: Deprecate code that needs to be cleaned up" \
			"🛂: Work on code related to authorization, roles and permissions" \
			"🩹: Simple fix for non-critical issue" \
			"🧐: Data exploration/inspection" \
			"⚰️: Remove dead code" \
			"🧪: Add a failing test" \
			"👔: Add or update business logic" \
			"🩺: Add or update healthchecks" \
			"🧱: Infrastructure related changes" \
			"💻: Improve developer experience" \
			"💸: Add sponsorships or money related infrastructure" \
			"🧵: Add or update code related to multithreading or concurrency" \
			"🦺: Add or update code related to validation" \
			--placeholder "type")

		if [[ "$?" -ne 0 ]]; then
			return $?
		fi

		EMOJI=$(echo $SELECTION | sed -e "s/\:.*//")

		SCOPE=$(gum input --placeholder "scope")

		if [[ "$?" -ne 0 ]]; then
			return $?
		fi

		MESSAGE=$(gum input --placeholder "message")

		if [[ "$?" -ne 0 ]]; then
			return $?
		fi

		COMMIT="${EMOJI}${SCOPE:+(${SCOPE}):} $MESSAGE"

		DO_COMMIT=$(gum confirm "$COMMIT" --affirmative="Commit" --negative="Cancel")

		if [[ "$?" -ne 0 ]]; then
			return $?
		fi

		git commit -m "$COMMIT"

		DO_PUSH=$(gum confirm "Push changes?" --affirmative="Push" --negative="Cancel")

		if [[ "$?" -ne 0 ]]; then
			return $?
		fi

		git push
	}

	function m() {
		git status

		gum confirm "Commit these files?" --affirmative="Yes" --negative="No" --default="true"
		local COMMIT_FILES=$?

		if [[ "$COMMIT_FILES" -ne 0 ]]; then
			return 0
		fi

		gum confirm "Use AI (github-copilot/gpt-5-mini) to write a commit message?" --affirmative="Yes" --negative="No" --default="false"
		local AI_COMMIT_MESSAGE=$?

		if [[ "$AI_COMMIT_MESSAGE" -eq 0 ]]; then
			gum confirm "Add additional context?" --affirmative="Yes" --negative="No" --default="false"
			local ADD_CONTEXT=$?

			if [[ "$ADD_CONTEXT" -eq 0 ]]; then	
				local CONTEXT_MESSAGE=$(gum write --placeholder "context")
				local CONTEXT=$(echo -e "<context>\n$CONTEXT_MESSAGE\n</context>")
			else
				local CONTEXT=""
			fi

			local GUIDE=$(cat ~/.ysh/plugins/yolocat/AI-commit.md)
			local DIFF=$(git diff --cached)
			local PROMPT=$(echo -e "$GUIDE\n$CONTEXT\n<diff>\n$DIFF\n</diff>")

			local MESSAGE=$(copilot --prompt "$PROMPT" --model "gpt-5-mini" --allow-tool="" --allow-url="" --silent --disable-builtin-mcps --disallow-temp-dir)

			local COMMIT=$(gum write --value "$MESSAGE" --width 100 --height 5 --char-limit=0)
		else
			local TYPE
			local TYPE_STATUS

			TYPE=$(gum filter "feat" "fix" "build" "chore" "ci" "docs" "style" "refactor" "perf" "test" --placeholder "type")
			TYPE_STATUS=$?

			if [[ "$TYPE_STATUS" -ne 0 ]]; then
				return $TYPE_STATUS
			fi

			local SCOPE
			local SCOPE_STATUS

			SCOPE=$(gum input --placeholder "scope")
			SCOPE_STATUS=$?

			if [[ "$SCOPE_STATUS" -ne 0 ]]; then
				return $SCOPE_STATUS
			fi

			local MESSAGE
			local MESSAGE_STATUS

			MESSAGE=$(gum input --placeholder "message")
			MESSAGE_STATUS=$?

			if [[ "$MESSAGE_STATUS" -ne 0 ]]; then
				return $MESSAGE_STATUS
			fi

			gum confirm "Add body?" --affirmative="Add" --negative="Skip" --default="false"
			local ADD_BODY=$?

			if [[ "$ADD_BODY" -eq 0 ]]; then
				local BODY=$(gum write --placeholder "body")
			fi

			gum confirm "Breaking Changes?" --affirmative="Breaking!" --negative="Nope" --default="false"
			local BREAKING=$?

			if [[ "$BREAKING" -ne 0 ]]; then
				local COMMIT="${TYPE}${SCOPE:+(${SCOPE})}: $MESSAGE"
			else
				local COMMIT="${TYPE}${SCOPE:+(${SCOPE})}!: $MESSAGE"

				local BREAKING_CHANGES
				local BREAKING_CHANGES_STATUS

				BREAKING_CHANGES=$(gum input --placeholder "breaking changes")
				BREAKING_CHANGES_STATUS=$?

				if [[ "$BREAKING_CHANGES_STATUS" -ne 0 ]]; then
					return $BREAKING_CHANGES_STATUS
				fi

				local BODY="${BODY:+${BODY}\n\n}BREAKING CHANGES: $BREAKING_CHANGES"
			fi
		fi

		gum confirm "$COMMIT" --affirmative="Commit" --negative="Cancel"
		local DO_COMMIT=$?

		if [[ "$DO_COMMIT" -ne 0 ]]; then
			return $DO_COMMIT
		fi

		if [[ -n "$BODY" ]]; then
			git commit -m "$COMMIT" -m "$BODY"
		else
			git commit -m "$COMMIT"
		fi

		gum confirm "Push changes?" --affirmative="Push" --negative="Cancel"
		local DO_PUSH=$?

		if [[ "$DO_PUSH" -ne 0 ]]; then
			return $DO_PUSH
		fi

		git push
	}

	function e() {
		nvim "${@:-.}"
	}

	function gclone() {
		if [[ "$1" == *"/"* ]]; then
			command git clone https://github.com/$1 ${@:2}
		else
			command git clone https://github.com/$(git config --get user.name)/$1 ${@:2}
		fi
	}
	
	function replace() {                                      
		local search="$1"
		local replacement="$2"

		export _YOLOCAT_SEARCH="$search" _YOLOCAT_REPLACEMENT="$replacement"

		rg -Ul -e "$SEARCH" | xargs -r perl -i -0pe \
			  's/$ENV{_YOLOCAT_SEARCH}/$ENV{_YOLOCAT_REPLACEMENT}/gm'

		unset _YOLOCAT_SEARCH _YOLOCAT_REPLACEMENT
	}

	function ip() {
		local IP=$(ipconfig getifaddr en0)

		if [[ "$1" == "--pure" ]]; then
			echo "$IP"
			return 0
		elif [[ "$1" == "" ]]; then
			ping -o -c 1 -t 1 $IP 1&>/dev/null 2&>/dev/null && echo "Local IP is locally reachable: $IP" || echo "Local IP is NOT reachable: $IP"
			echo "(use ip --help for more commands)"
			return 0
		elif [[ "$1" == "--help" ]]; then
		else
			echo "Unknown argument \`$1\`\n"
		fi

		echo "local IP helper"
		echo "  by yolocat"
		echo ""
		echo "Commands"
		echo "  ip           Outputs and tests the local IPv4"
		echo "  ip --pure    Outputs the local IPv4 only"
		echo ""
		echo "  ip --help    Shows this help page"
	}

	function fdgit() {
		fd --hidden --type d '^\.git$' --prune |
			while IFS= read -r gitdir; do
				repo=${gitdir%/.git/}

				if test -z "$(git -C "$repo" status --porcelain)"
				then
					printf '\033[37m%s\033[0m\n' "$repo"
				else
					printf '\033[31m%s\033[37m*\033[0m\n' "$repo"
				fi
			done
	}
}
