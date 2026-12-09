# ~/.zshenv — sourced for ALL zsh instances (login, interactive, script)
# Must be fast and non-interactive safe. No prompts, no compinit.

# XDG base
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}

# Zsh config lives here (mirrors ~/.config/nvim)
export ZDOTDIR=${ZDOTDIR:-$HOME/.config/zsh}

# Core PATH (prepend, no duplicates via typeset -U)
typeset -U path
path=(
  $HOME/.local/bin
  $HOME/.cargo/bin
  /opt/homebrew/bin
  /opt/homebrew/sbin
  /usr/local/bin
  /usr/bin
  /bin
  /usr/sbin
  /sbin
  $path
)
export PATH

# Rust
[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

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