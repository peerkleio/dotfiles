# home-mac-specific zsh additions — loaded automatically by Oh My Zsh

# NVM
export NVM_DIR="$HOME/.nvm"
# shortcut: assumes alias/default is a version prefix like "22"; for lts/* or "node" aliases run `nvm use default`
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" --no-use && path=($NVM_DIR/versions/node/v$(<$NVM_DIR/alias/default)*/bin(Nn[-1]) $path)
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# 1Password shell plugins (gh, doctl) — tokens injected per command instead of exported globally
[[ -f "$HOME/.config/op/plugins.sh" ]] && source "$HOME/.config/op/plugins.sh"

alias gam="$HOME/bin/gam7/gam"
