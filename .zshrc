# ~/.zshrc — interactive login shells only
# Sources modular rc files from $ZDOTDIR/rc/

# Bail if not interactive
[[ $- != *i* ]] && return

# Zsh options
setopt AUTO_CD              # cd by typing dir name
setopt AUTO_PUSHD           # pushd on cd
setopt PUSHD_IGNORE_DUPS    # no duplicate dirs
setopt PUSHD_SILENT         # no pushd output
setopt EXTENDED_GLOB        # better globbing
setopt NO_CASE_GLOB         # case-insensitive glob
setopt INTERACTIVE_COMMENTS # allow comments in interactive
setopt NO_BEEP              # silence bell
setopt CORRECT              # command correction
setopt HASH_CMDS            # hash commands for speed
setopt HASH_DIRS            # hash dirs for speed

# History (see rc/core.zsh for details)
HISTFILE=$ZDOTDIR/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY     # timestamp
setopt HIST_IGNORE_ALL_DUPS # no dups
setopt HIST_IGNORE_SPACE    # ignore leading space
setopt HIST_REDUCE_BLANKS   # trim blanks
setopt SHARE_HISTORY        # share across sessions
setopt INC_APPEND_HISTORY   # append immediately

# Completion
autoload -Uz compinit
compinit -d $ZDOTDIR/.zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # case-insensitive
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'

# Source rc modules
for f in $ZDOTDIR/rc/*.zsh; do
  [[ -r $f ]] && source $f
done

# Starship prompt (last, after rc)
eval "$(starship init zsh)"

# Load local overrides (secrets, machine-specific) — gitignored
# sops-encrypted version takes priority
if [[ -f $ZDOTDIR/rc/local.zsh.enc ]]; then
  eval "$(sops -d $ZDOTDIR/rc/local.zsh.enc 2>/dev/null)"
elif [[ -f $ZDOTDIR/rc/local.zsh ]]; then
  source $ZDOTDIR/rc/local.zsh
fi

# Load local functions
[[ -f $ZDOTDIR/rc/functions.zsh ]] && source $ZDOTDIR/rc/functions.zsh

# Plugins (source after compinit, only with TTY)
if [[ -t 0 ]]; then
  source $ZDOTDIR/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
  source $ZDOTDIR/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  # zsh-history-substring-search removed (use atuin instead)

  # Autosuggest config
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
  ZSH_AUTOSUGGEST_USE_ASYNC=1
fi