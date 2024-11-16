export PLUGIN_RUN_PROFILE=1

plugin() {
	[ "$YSH_RUN" = "profile" ] && eval "$(/opt/homebrew/bin/brew shellenv)"
	[ "$YSH_RUN" = "rc" ] && export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
}
