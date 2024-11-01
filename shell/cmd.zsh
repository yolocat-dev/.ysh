function reload() {
	echo "Note: Reloading does not \"uninitialize\" plugins, just re-initialize them. When removing plugins, please restart your shell."
	if [ -v YSH_RUN_ENV ]; then
		export YSH_RUN="env"
		source "$YSH/shell/load.zsh"
	fi

	if [ -v YSH_RUN_PROFILE ]; then
		export YSH_RUN="profile"
		source "$YSH/shell/load.zsh"
	fi

	if [ -v YSH_RUN_RC ]; then
		export YSH_RUN="rc"
		source "$YSH/shell/load.zsh"
	fi

	if [ -v YSH_RUN_LOGIN ]; then
		export YSH_RUN="login"
		source "$YSH/shell/load.zsh"
	fi
}
