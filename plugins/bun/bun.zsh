plugin() {
	export BUN_INSTALL="$HOME/.bun"
	export PATH="$BUN_INSTALL/bin:$PATH"
	[ -s "/Users/yolocat/.bun/_bun" ] && source "/Users/yolocat/.bun/_bun"
}
