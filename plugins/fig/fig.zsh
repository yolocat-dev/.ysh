export PLUGIN_RUN_PROFILE=1

plugin_pre() {
	[ "$YSH_RUN" = "rc" ] && [[ -f "$HOME/.fig/shell/zshrc.pre.zsh" ]] && builtin source "$HOME/.fig/shell/zshrc.pre.zsh"
	[ "$YSH_RUN" = "profile" ] && [[ -f "$HOME/.fig/shell/zprofile.pre.zsh" ]] && builtin source "$HOME/.fig/shell/zprofile.pre.zsh"
}

plugin_post() {
	[ "$YSH_RUN" = "rc" ] && [[ -f "$HOME/.fig/shell/zshrc.post.zsh" ]] && builtin source "$HOME/.fig/shell/zshrc.post.zsh"
	[ "$YSH_RUN" = "profile" ] && [[ -f "$HOME/.fig/shell/zprofile.post.zsh" ]] && builtin source "$HOME/.fig/shell/zprofile.post.zsh"
}
