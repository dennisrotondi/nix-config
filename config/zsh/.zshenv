# Editor — Neovim everywhere (git commits, lazygit `e`, `v`)
export EDITOR="nvim"
export VISUAL="nvim"

# Language and GPG
export LANG="en_US.UTF-8"
export GPG_TTY=$(tty)
export _ZO_DOCTOR=0

# Nix profile for non-interactive shells too (`ssh host '<cmd>'`, `ssh -t host zellij a`):
# .zshrc puts it on PATH, but `zsh -c` reads only this file. The dir exists only on Linux
# (standalone home-manager), so this does nothing on the Mac.
[[ -d "$HOME/.nix-profile/bin" ]] && path=("$HOME/.nix-profile/bin" $path)

# Local secrets — create this file and add API keys, never commit it
# Example: export ANTHROPIC_API_KEY=sk-ant-...
[[ -f "$HOME/.zshenv.local" ]] && source "$HOME/.zshenv.local"
