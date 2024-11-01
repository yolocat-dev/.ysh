PLUGIN_RUN_LOGIN=1

plugin_post() {
	[ $YSH_RUN = "login" ] && . /opt/homebrew/opt/asdf/libexec/asdf.sh
}
