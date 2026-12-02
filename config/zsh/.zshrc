# .zshrc — Modern ZSH config (2026)
# Plugin manager: zinit (https://github.com/zdharma-continuum/zinit)
# Tools that may be missing (boxes without nix) are guarded.
# zinit bootstrap
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"
# plugins (turbo mode — loaded after prompt for instant startup)
zinit light zsh-users/zsh-autosuggestions
zinit light zdharma-continuum/fast-syntax-highlighting
zinit ice wait lucid; zinit light zsh-users/zsh-completions
zinit ice wait lucid; zinit light Aloxaf/fzf-tab

command -v direnv &>/dev/null && eval "$(direnv hook zsh)"
# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY

# completion
# Homebrew's completions (brew, docker, zed, ...) in every shell, not only login ones (.zprofile)
[[ -d /opt/homebrew/share/zsh/site-functions ]] && fpath+=(/opt/homebrew/share/zsh/site-functions)
autoload -Uz compinit
# -C skips checking the dump, so keep one per zsh version: an upgrade then builds a fresh one
# instead of loading the old version's
compinit -C -d "$HOME/.zcompdump-$ZSH_VERSION"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:*' use-fzf-default-opts yes   # Catppuccin colors from FZF_DEFAULT_OPTS

# ros2 / colcon tab completion when the ROS env came from bash (e.g. a ~/.bashrc), not setup.zsh
if [[ -n "$ROS_DISTRO" ]] && command -v register-python-argcomplete3 &>/dev/null; then
  autoload -Uz bashcompinit
  bashcompinit
  eval "$(register-python-argcomplete3 ros2)"
  eval "$(register-python-argcomplete3 colcon)"
fi

# options
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt CORRECT
setopt INTERACTIVE_COMMENTS

# vi mode
bindkey -v
export KEYTIMEOUT=1

# restore useful emacs bindings in insert mode
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey '^R' history-incremental-search-backward
bindkey '^P' up-line-or-history
bindkey '^N' down-line-or-history

# backspace/^W/^U delete past where insert mode was entered (the vi-* defaults stop there)
bindkey '^?' backward-delete-char
bindkey '^H' backward-delete-char
bindkey '^W' backward-kill-word
bindkey '^U' backward-kill-line

# ^V (insert next key literally) ate the start of a following paste: its end then ran as
# Esc + "201~" in normal mode, flipping the case of the last pasted letter
bindkey -r '^V'

# ^Z on an empty prompt resumes the last suspended job: ^Z in nvim, run something, ^Z back
# (the leading space keeps `fg` out of history, see HIST_IGNORE_SPACE)
function fg-on-ctrl-z {
  if [[ -z $BUFFER ]]; then
    BUFFER=' fg'
    zle accept-line
  fi
}
zle -N fg-on-ctrl-z
bindkey '^Z' fg-on-ctrl-z

# block cursor in normal mode, beam in insert mode
function zle-keymap-select {
  if [[ $KEYMAP == vicmd ]]; then
    echo -ne '\e[2 q'
  else
    echo -ne '\e[6 q'
  fi
}
zle -N zle-keymap-select

# path
path=(
  "$HOME/.nix-profile/bin"
  "$HOME/.nix-profile/sbin"
  "$HOME/.local/bin"
  "$HOME/bin"
  # nix-darwin's profiles (home-manager's packages, then the system's) ahead of Homebrew, so a
  # brew formula can't shadow the nix package of the same name. Mac only; absent elsewhere
  "/etc/profiles/per-user/$USER/bin"
  "/run/current-system/sw/bin"
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  "/usr/local/bin"
  "/Library/TeX/texbin"   # MacTeX (latexmk, pdflatex, ...)
  "$HOME/.cargo/bin"
  "$HOME/.bun/bin"
  $path
)
export PATH
typeset -U path

# ROS 2 Jazzy (Ubuntu only — skipped where it isn't installed)
[[ -f /opt/ros/jazzy/setup.zsh ]] && source /opt/ros/jazzy/setup.zsh

# environment
export TERM=xterm-256color
if command -v bat &>/dev/null; then
  export PAGER="bat --paging=auto"
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi
export BUN_INSTALL="$HOME/.bun"

# Catppuccin Mocha for CLI tools
export BAT_THEME="Catppuccin Mocha"
export EZA_CONFIG_DIR="$HOME/.config/eza"   # same path on macOS (not ~/Library)
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8 \
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
--color=selected-bg:#45475A \
--color=border:#6C7086,label:#CDD6F4"
# fzf lists files with fd, which skips what .gitignore ignores (colcon build/ install/ log/)
if command -v fd &>/dev/null; then
  export FZF_DEFAULT_COMMAND='fd --type file --follow --hidden --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi

# navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias -- -="cd -"

# listing
if command -v eza &>/dev/null; then
  alias ls="eza --color=always --group-directories-first --icons"
  alias ll="eza -l --git --header --color=always --group-directories-first --icons"
  alias la="eza -la --git --header --color=always --group-directories-first --icons"
  alias lt="eza --tree --level=2 --color=always --icons"
else
  alias ls="ls --color=auto --group-directories-first"
  alias ll="ls -lh"
  alias la="ls -lAh"
fi

# modern replacements
command -v bat &>/dev/null && alias cat="bat"
command -v rg &>/dev/null && alias grep="rg"
command -v fd &>/dev/null && alias find="fd"
command -v btop &>/dev/null && alias top="btop"

# git: ohmyzsh's git aliases (no omz overhead), then mine, which replace its versions (gc, glog).
# Loaded here, not in turbo mode: a turbo load came after this file and overrode mine; and after
# compinit, since the plugin calls compdef
zinit snippet OMZP::git
zinit cdreplay -q   # zinit holds back plugins' compdef calls: apply them now (completion for gccd, ggpnp, ...)
alias lg="lazygit"
alias gs="git status -sb"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git pull"
alias gd="git diff"
alias gco="git checkout"
alias gb="git branch"
alias glog="git log --oneline --graph --decorate --all"

# misc
alias v='${VISUAL:-vi}'
alias vi='${VISUAL:-vi}'
alias py="python3"
alias reload="exec zsh"
alias path='echo -e ${PATH//:/\\n}'
alias z="zellij"
alias za="zellij attach"

# tools
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
else
  PROMPT='%F{blue}%~%f %F{green}❯%f '
fi

command -v atuin &>/dev/null && eval "$(atuin init zsh)"

command -v fzf &>/dev/null && source <(fzf --zsh)

# zellij: auto-start on interactive shells (skip inside Zed terminal, over SSH, and where zsh isn't
# the login shell, e.g. started from bash on a shared account, so nobody lands in my session)
if command -v zellij &>/dev/null && [[ -z "$ZELLIJ" ]] && [[ "$TERM_PROGRAM" != "zed" ]] && [[ -z "$SSH_TTY" ]] && [[ "$SHELL" == *zsh ]]; then
  zellij attach --create
fi

command -v zoxide &>/dev/null && eval "$(zoxide init zsh --cmd cd)"

# Claude Code runs its commands with this file's options and aliases (its shell snapshot) but
# writes them like bash and expects plain coreutils output. Last, so the aliases exist to remove
if [[ -n $CLAUDECODE ]]; then
  setopt SH_WORD_SPLIT NO_NOMATCH
  unalias ls cat 2>/dev/null
fi
