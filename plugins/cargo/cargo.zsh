export PLUGIN_RUN_ENV=1

plugin() {
	[ "$YSH_RUN" = "env" ] && . "$HOME/.cargo/env"
}
