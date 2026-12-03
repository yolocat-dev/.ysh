PLUGIN_RUN_LOGIN=1

plugin_post() {
	export PATH="$HOME/bin:$PATH"
	export ASDF_DATA_DIR="/Users/$(whoami)/.asdf"
	export PATH="$ASDF_DATA_DIR/shims:$PATH"
}
