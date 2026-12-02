# AGENTS.md

Guidance for coding agents working in this repository.

## Overview

This is a [Dotbot](https://github.com/anishathalye/dotbot)-based dotfiles manager using a profile system to apply environment-specific configurations across macOS and Debian Linux.

## Installation

```bash
# Clone with submodules
git clone --recursive <repo-url>

# Run the installer (auto-detects current environment)
./install
```

The `install` script iterates all profiles, runs each profile's `detect` script, and applies matching profiles via Dotbot using their `install.conf.yaml`.

## Profile Architecture

Profiles live in `profiles/` and each contains:

- `detect` — shell script that exits 0 if the profile applies to the current system
- `install.conf.yaml` — Dotbot configuration (links, directory creation, shell commands)
- `config/` — dotfiles to be symlinked into `$HOME`
- `oh-my-zsh/custom/` — Zsh customizations sourced by Oh My Zsh
- `packages` — apt package list (`debian` only)

### Profiles

| Profile | Detect condition | Purpose |
|---------|-----------------|---------|
| `common` | Always applies | Base config for all environments |
| `clio-mac` | macOS + `/opt/clio/bin/dev` exists | Work Mac configuration |
| `home-mac` | macOS + user=`pallan` | Personal Mac configuration |
| `debian` | `/etc/debian_version` exists | Debian Linux configuration |

`install` runs matching profiles in alphabetical order (`clio-mac`, `common`, `debian`, `home-mac`), so two profiles must never link the same target. Machine-specific pieces are separate files that only one profile links, e.g. `~/.gitconfig-user` and `~/.gitconfig-signing`, which the shared `.gitconfig` includes.

`install-container` is a lightweight alternative for dev containers: it only links `~/.gitconfig-user` to the work identity.

## Adding a New Profile

1. Create `profiles/<name>/detect` (exit 0 when applicable)
2. Create `profiles/<name>/install.conf.yaml` with Dotbot directives
3. Add config files under `profiles/<name>/config/` as needed

## Zsh Configuration Layering

1. `common/config/.zshrc` — base Oh My Zsh setup with plugins
2. `common/config/oh-my-zsh/custom/custom.zsh` — history settings
3. `<profile>/oh-my-zsh/custom/macosx.zsh` or `debian.zsh` — OS/profile-specific PATH, env vars, tool initialization

Both macOS `macosx.zsh` files source `common/config/zsh/macos-base.zsh` (locale, editor, arm64/YJIT flags, Go, Homebrew, p10k). The profile files add PATH, the Powerlevel10k theme and tool setup (rbenv/nodenv/pyenv on clio-mac).

## Dotbot Directives

The `install.conf.yaml` files use these Dotbot directives:
- `clean` — remove dead symlinks
- `create` — make directories
- `link` — symlink files into `$HOME` (with `force: true` default)
- `shell` — run arbitrary commands (used to clone Zsh plugins, install packages)

## Key Files

- `common/config/.gitconfig` — git aliases and core settings (rebase-on-pull, patience diff); includes `~/.gitconfig-user` and `~/.gitconfig-signing`
- `common/config/.zshrc` — Oh My Zsh base with plugins list
- `common/config/gitconfig-user-work` — work identity (clio-mac, debian, containers)
- `home-mac/config/gitconfig-user-personal` — personal identity (`pallan@allanweb.ca`)
- `clio-mac/config/gitconfig-signing` — SSH commit signing via 1Password (clio-mac only)
- `home-mac/oh-my-zsh/custom/home.zsh` — adds NVM and sources 1Password shell plugins (`~/.config/op/plugins.sh`)
