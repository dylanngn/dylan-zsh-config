# rc/tools.zsh — lazy-loaded tool integrations (zoxide, fzf, fnm, pyenv, direnv, atuin, navi)

# Zoxide (smart cd) — eager init (fast enough)
eval "$(zoxide init zsh --cmd=z)"
alias zi='zoxide query -i'

# thefuck (command correction) — alias eval is cheap; binary is Python at call time
if command -v thefuck >/dev/null; then
  alias fuck='thefuck'
fi

# FZF — keybindings and completion
if [[ -f /opt/homebrew/opt/fzf/shell/key-bindings.zsh ]]; then
  source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
fi
if [[ -f /opt/homebrew/opt/fzf/shell/completion.zsh ]]; then
  source /opt/homebrew/opt/fzf/shell/completion.zsh
fi
# FZF options
export FZF_DEFAULT_OPTS='
  --height 40%
  --layout=reverse
  --border=rounded
  --color=fg:#c0caf5,bg:#1a1b26,hl:#bb9af7
  --color=fg+:#c0caf5,bg+:#292e42,hl+:#7dcfff
  --color=info:#7aa2f7,prompt:#7dcfff,pointer:#bb9af7
  --color=marker:#9ece6a,spinner:#bb9af7,header:#565f89
'
# FZF with preview
export FZF_CTRL_T_OPTS="
  --preview 'bat --color=always --style=numbers --line-range=:500 {}'
  --bind 'ctrl-/:toggle-preview'
"
export FZF_ALT_C_OPTS="
  --preview 'eza --tree --level=2 --color=always --icons=auto {}'
"

# FNM (fast node manager) — lazy init via wrapper
fnm_init_done=0
fnm() {
  if [[ $fnm_init_done -eq 0 ]]; then
    eval "$(command fnm env --use-on-cd --shell zsh)"
    fnm_init_done=1
  fi
  command fnm "$@"
}
# Ensure node is available for tools that need it
if command -v fnm >/dev/null && [[ -d $FNM_PATH ]]; then
  export FNM_DIR=$FNM_PATH
  export FNM_MULTISHELL_PATH=$FNM_DIR/current
  export FNM_NODE_DIST_MIRROR=https://nodejs.org/dist
  # Auto-switch on cd (handled by fnm env --use-on-cd)
fi

# Pyenv — lazy init
pyenv_init_done=0
pyenv() {
  if [[ $pyenv_init_done -eq 0 ]]; then
    eval "$(command pyenv init - zsh)"
    eval "$(command pyenv virtualenv-init -)"
    pyenv_init_done=1
  fi
  command pyenv "$@"
}
# Shorthand
alias py='python3'
alias pip='pip3'
alias venv='python3 -m venv .venv && source .venv/bin/activate'

# Direnv — hook into chpwd
if command -v direnv >/dev/null; then
  eval "$(direnv hook zsh)"
fi

# Atuin (history) — replace Ctrl+R if atuin present
if command -v atuin >/dev/null; then
  eval "$(atuin init zsh --disable-up-arrow)"
  bindkey '^R' atuin-search
  bindkey '^[[A' atuin-search  # Ctrl+Up to search history
  bindkey '^[[B' atuin-search  # Ctrl+Down
fi

# Navi (cheatsheets)
if command -v navi >/dev/null; then
  eval "$(navi widget zsh)"
fi

# Clipboard history (file-based) — bind Alt+V
bindkey '^[v' cpyhist  # Alt+V for clipboard history
alias past='pbpaste'

# Homebrew completions (FPATH already updated by compinit in .zshrc)
if type brew &>/dev/null; then
  FPATH=$(brew --prefix)/share/zsh-completions:$FPATH
fi

# Docker completion
if [[ -f /Applications/Docker.app/Contents/Resources/etc/docker.zsh-completion ]]; then
  fpath=(/Applications/Docker.app/Contents/Resources/etc $fpath)
fi

# Hermes Agent — lazy init
if [[ -f ~/.hermes/hermes-agent/.hermes/bin/hermes ]]; then
  export HERMES_BIN=~/.hermes/hermes-agent/.hermes/bin/hermes
  export HERMES_CONFIG=~/.hermes/config.yaml
  export HERMES_ENV=~/.hermes/.env
  # .local/bin already in PATH from .zshenv
  # Alias for convenience
  alias hermes-gateway='launchctl kickstart -k gui/$(id -u)/ai.hermes.gateway'
  alias hermes-logs='log stream --predicate "subsystem == \"ai.hermes.gateway\"" --level info'
fi