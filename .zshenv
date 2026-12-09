# ~/.zshenv — sourced for ALL zsh instances (login, interactive, script)
# Must be fast and non-interactive safe. No prompts, no compinit.
# Single source of truth for PATH — all tools via Homebrew (formula) or Rust (cargo)

# XDG base
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}

# Zsh config lives here (mirrors ~/.config/nvim)
export ZDOTDIR=${ZDOTDIR:-$HOME/.config/zsh}

# Homebrew prefix (Apple Silicon)
export HOMEBREW_PREFIX=/opt/homebrew

# Core PATH — explicit, deduplicated via typeset -U
# Order: user local → cargo → homebrew → system
# Reset to system minimum first to avoid inheriting duplicates from parent
export PATH="/usr/bin:/bin:/usr/sbin:/sbin"
typeset -U path
path=(
  $HOME/.local/bin              # User scripts (hermes, etc.)
  $HOME/.cargo/bin              # Rust (rustup)
  $HOMEBREW_PREFIX/bin          # Homebrew formulae
  $HOMEBREW_PREFIX/sbin         # Homebrew sbin
  $HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin  # GNU coreutils (ls, find, etc.)
  $HOMEBREW_PREFIX/opt/findutils/libexec/gnubin  # GNU find
  $HOMEBREW_PREFIX/opt/gnu-sed/libexec/gnubin    # GNU sed
  $HOMEBREW_PREFIX/opt/gnu-tar/libexec/gnubin    # GNU tar
  $HOMEBREW_PREFIX/opt/grep/libexec/gnubin       # GNU grep
  /usr/local/bin                # Legacy /usr/local
  /usr/bin
  /bin
  /usr/sbin
  /sbin
)
export PATH

# opencode (binary install)
[[ -d $HOME/.opencode/bin ]] && path=($HOME/.opencode/bin $path)

# Language runtimes (lazy-loaded in rc/tools.zsh, but ensure shims on PATH)
# fnm (Node.js) - adds itself via fnm env
# pyenv (Python) - adds itself via pyenv init
# go - installed via Homebrew, bin in HOMEBREW_PREFIX/bin

# Rust — path already includes $HOME/.cargo/bin; skip .cargo/env to avoid double-prepend
# [[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

# Editor
export EDITOR=nvim
export VISUAL=nvim
export GIT_EDITOR=nvim

# Pager
export PAGER=less
export LESS='-R -F -X'

# FZF default (fd if available)
if command -v fd >/dev/null; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi

# Bat theme
export BAT_THEME=ansi

# Delta
export DELTA_FEATURES=+side-by-side

# Locale
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Docker CLI plugin path
export DOCKER_CONFIG=${DOCKER_CONFIG:-$HOME/.docker}