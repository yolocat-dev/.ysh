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
	alias t="TEMP_OPT=\$(echo \"\$(tmux ls)\\nnew session\" | gum choose | sed -e \"s/\\:.*//\"); [[ \"\$TEMP_OPT\" = \"new session\" ]] && tmux new-session -s \$(gum input --placeholder \"enter session name\") || tmux a -t \$TEMP_OPT"
	alias loc="git ls-files | xargs wc -l"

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
}
