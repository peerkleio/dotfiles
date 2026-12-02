# Dotfiles Repository

This repository manages terminal and shell configuration for multiple environments using [Dotbot](https://github.com/anishathalye/dotbot).

## Features
- Profile-based setup for macOS, Debian, and shared/common configs
- Automated installation using Dotbot
- Modular Zsh and Oh My Zsh configuration
- apt package list for Debian

## Requirements
- `git`
- `bash`
- `zsh` and [Oh My Zsh](https://ohmyz.sh/) installed first (profiles link into `~/.oh-my-zsh/custom/`)
- [Dotbot](https://github.com/anishathalye/dotbot) (included as a submodule)
- For macOS: [Homebrew](https://brew.sh/)
- For Zsh plugins: `rbenv`, `nodenv`, `pyenv` (optional, but scripts check for them)

## Setup
1. **Clone the repository:**
   ```sh
   git clone --recursive <repo-url>
   cd dotfiles
   ```
2. **Run the install script:**
   ```sh
   ./install
   ```
   The script will auto-detect your environment and apply the appropriate profile.

## Extending
- Add new profiles in the `profiles/` directory with a `detect` script and `install.conf.yaml`.
- Place custom Zsh scripts in the appropriate `oh-my-zsh/custom/` directory.
- Add Debian packages to `profiles/debian/packages` (installed with apt).

## Security
- Do **not** store secrets or API keys directly in these files. Use environment variables or secret managers.

## Troubleshooting
- If you see errors about missing tools, ensure all requirements are installed.
- For plugin issues, check that the relevant plugin managers (e.g., `rbenv`, `nodenv`, `pyenv`) are installed.

---

*For more details, see the comments in each configuration file.*