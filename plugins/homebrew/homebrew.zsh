export PLUGIN_RUN_PROFILE=1

plugin() {
	[ "$YSH_RUN" = "profile" ] && eval "$(/opt/homebrew/bin/brew shellenv)"
}
