# Add local binaries to PATH
export PATH="$HOME/.local/bin:$PATH"

# If you use Homebrew alongside Nix, load it here
if [[ -f "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
  # shellenv also exports FPATH, and a zsh started from this one (a zellij pane) takes an inherited
  # FPATH as its whole fpath: zsh-version dirs included, which go stale with a zsh upgrade. Keep it
  # in this shell; .zshrc adds Homebrew's completions to every shell
  typeset +x FPATH
fi