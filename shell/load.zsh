ysh_runpre() {
	plugin_pre() {}

	ysh_resetenv

	source "$YSH/plugins/$1"

	ysh_checkrun
	[[ $? -eq 0 ]] && plugin_pre
}

ysh_run() {
	plugin() {}

	ysh_resetenv

	source "$YSH/plugins/$1"

	ysh_checkrun
	[[ $? -eq 0 ]] && plugin
}

ysh_runpost() {
	plugin_post() {}

	ysh_resetenv

	source "$YSH/plugins/$1"

	ysh_checkrun
	[[ $? -eq 0 ]] && plugin_post
}

ysh_runall() {
	cd "$YSH/plugins"
	if ! command -v fd &> /dev/null; then
		FILES=$(find . -type f -name '*.zsh')
	else
		FILES=$(fd '.zsh$' -utf --prune)
	fi
	PREVPATH="$OLDPWD"
	cd "$PREVPATH"
	for f in ${(f)FILES}; do
		ysh_runpre $f
	done
	for f in ${(f)FILES}; do
		ysh_run $f
	done
	for f in ${(f)FILES}; do
		ysh_runpost $f
	done
	cd "$PREVPATH"
}

ysh_loadcmd() {
	source "$YSH/shell/cmd.zsh"
}

ysh_resetenv() {
	export PLUGIN_RUN_ENV=0
	export PLUGIN_RUN_PROFILE=0
	export PLUGIN_RUN_LOGIN=0
	export PLUGIN_RUN_LOGOUT=0
}

ysh_checkrun() {
	if [ "$YSH_RUN" = "env" ]; then
		[[ "$PLUGIN_RUN_ENV" -eq 1 ]] && return 0
		return 1
	elif [ "$YSH_RUN" = "profile" ]; then
		[[ "$PLUGIN_RUN_PROFILE" -eq 1 ]] && return 0
		return 1
	elif [ "$YSH_RUN" = "login" ]; then
		[[ "$PLUGIN_RUN_LOGIN" -eq 1 ]] && return 0
		return 1
	elif [ "$YSH_RUN" = "logout" ]; then
		[[ "$PLUGIN_RUN_LOGOUT" -eq 1 ]] && return 0
		return 1
	fi
}

[ "$YSH_RUN" = "rc" ] && ysh_loadcmd
ysh_runall
