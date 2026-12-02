# 1Password's SSH agent socket path differs by OS; only set it on macOS.
if [[ "$OSTYPE" == darwin* ]]; then
  export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
fi

if [[ -f "$HOME/.cargo/env" ]]; then . "$HOME/.cargo/env"; fi
