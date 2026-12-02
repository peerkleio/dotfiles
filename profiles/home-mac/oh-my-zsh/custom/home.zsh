# home-mac-specific zsh additions — loaded automatically by Oh My Zsh

# Docker completions (portable path)
[[ -d "$HOME/.docker/completions" ]] && fpath=($HOME/.docker/completions $fpath)

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# 1Password shell plugins (gh, doctl) — tokens injected per command instead of exported globally
[[ -f "$HOME/.config/op/plugins.sh" ]] && source "$HOME/.config/op/plugins.sh"

alias gam="$HOME/bin/gam7/gam"
