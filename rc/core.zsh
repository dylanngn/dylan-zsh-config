# rc/core.zsh — core interactive settings, keybindings, history

# Keybindings: emacs (default) with enhancements
bindkey -e
bindkey '^[[A' history-substring-search-up    # Up
bindkey '^[[B' history-substring-search-down  # Down
bindkey '^[[1;5C' forward-word                # Ctrl+Right
bindkey '^[[1;5D' backward-word               # Ctrl+Left
bindkey '^H' backward-kill-word               # Ctrl+Backspace
bindkey '^[[3;5~' kill-word                   # Ctrl+Delete
bindkey '^[[3~' delete-char                   # Delete
bindkey '^R' fzf-history-widget               # Ctrl+R fzf history

# Word chars (stop at /, =, @, etc.)
WORDCHARS='*?_-.[]~=&;!#$%^(){}<>'

# Directory stack
DIRSTACKSIZE=20
alias d='dirs -v | head -10'

# Cdpath for common dirs
cdpath=($HOME $HOME/Projects $HOME/Volumes/Workspace/Projects)

# Disable flow control (Ctrl+S/Ctrl+Q)
stty -ixon 2>/dev/null

# Colors for ls/eza
if command -v eza >/dev/null; then
  alias ls='eza --group-directories-first --icons=auto'
  alias ll='eza -l --group-directories-first --icons=auto --git'
  alias la='eza -la --group-directories-first --icons=auto --git'
  alias lt='eza --tree --level=2 --icons=auto'
  alias llt='eza -l --tree --level=2 --icons=auto --git'
else
  alias ls='ls -G'
  alias ll='ls -lG'
  alias la='ls -laG'
fi

# Grep colors
export GREP_COLORS='mt=1;31'
alias grep='grep --color=auto'
alias rg='rg --colors=match:fg:red --colors=line:fg:blue'

# Diff
alias diff='delta'
alias gd='git diff --name-only | xargs delta'

# Bat as cat/pager
if command -v bat >/dev/null; then
  alias cat='bat --paging=never'
  alias less='bat --paging=always'
fi

# Git shortcuts
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit -v'
alias gp='git push'
alias gpl='git pull'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline -20'
alias gco='git checkout'
alias gb='git branch'
alias gst='git stash'
alias gf='git fetch'

# Editor
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# Utilities
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'
alias md='mkdir -p'
alias rd='rmdir'
alias h='history 1'
alias j='jobs -l'
alias path='echo -e ${PATH//:/\\n}'
alias reload='exec zsh'
alias zshconfig='$EDITOR $ZDOTDIR/.zshrc'
alias zshenv='$EDITOR $ZDOTDIR/.zshenv'

# macOS
alias showfiles='defaults write com.apple.finder AppleShowAllFiles YES; killall Finder'
alias hidefiles='defaults write com.apple.finder AppleShowAllFiles NO; killall Finder'
alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'

# IP
alias ip='curl -s https://ipinfo.io/ip'
alias localip='ipconfig getifaddr en0'

# Clipboard
alias copy='pbcopy'
alias paste='pbpaste'

# Docker
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dlog='docker logs -f'
alias dex='docker exec -it'

# Kubernetes
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deploy'
alias kl='kubectl logs -f'