export PLUGIN_RUN_PROFILE=1

plugin() {
	[ "$YSH_RUN" = "profile" ] && export PATH="$PATH:/Users/yolocat/Library/Application Support/JetBrains/Toolbox/scripts"
}
