# rc/aliases.zsh — command aliases (non-interactive safe)

# Eza (modern ls)
if command -v eza >/dev/null; then
  alias ls='eza --group-directories-first --icons=auto'
  alias ll='eza -l --group-directories-first --icons=auto --git'
  alias la='eza -la --group-directories-first --icons=auto --git'
  alias lt='eza --tree --level=2 --icons=auto'
  alias llt='eza -l --tree --level=2 --icons=auto --git'
  alias l1='eza -1 --icons=auto'
else
  alias ls='ls -G'
  alias ll='ls -lG'
  alias la='ls -laG'
fi

# Bat (cat with syntax highlighting)
if command -v bat >/dev/null; then
  alias cat='bat --paging=never'
  alias less='bat --paging=always'
  alias catt='bat --style=plain --paging=never'
fi

# Git
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit -v'
alias gp='git push'
alias gpl='git pull'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline -20 --graph --decorate'
alias gco='git checkout'
alias gb='git branch'
alias gst='git stash'
alias gf='git fetch'
alias grh='git reset --hard'
alias grs='git restore --staged'
alias gclean='git clean -fd'

# Editor
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias v.='nvim .'
alias vzsh='nvim $ZDOTDIR/.zshrc'
alias vze='nvim $ZDOTDIR/.zshenv'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'
alias md='mkdir -p'
alias rd='rmdir'

# Workspace projects (frecency-aware via zoxide, but quick aliases)
alias ws='cd /Volumes/Workspace/Projects'
alias ops='cd /Volumes/Workspace/Projects/inventum-ops'
alias platform='cd /Volumes/Workspace/Projects/inventum-platform'
alias sites='cd /Volumes/Workspace/Projects/inventum-sites'
alias growth='cd /Volumes/Workspace/Projects/inventum-web-growth'
alias odoo='cd /Volumes/Workspace/Projects/Odoo'
alias quant='cd /Volumes/Workspace/Projects/QuantAgent'
alias locolaca='cd /Volumes/Workspace/Projects/locolaca'
alias mingly='cd /Volumes/Workspace/Projects/mingly-invitation-system'
alias honbatour='cd /Volumes/Workspace/Projects/honbatour.com'
alias mail='cd /Volumes/Workspace/Projects/inventum-mail'
alias llm='cd /Volumes/Workspace/Projects/LLMTradingResearch'
alias yensao='cd /Volumes/Workspace/Projects/yensaohoanhuynh-web'

# System
alias h='history 1'
alias j='jobs -l'
alias path='echo -e ${PATH//:/\\n}'
alias reload='exec zsh'
alias ports='lsof -i -P -n | grep LISTEN'
alias myip='curl -s https://ipinfo.io/ip'
alias localip='ipconfig getifaddr en0'
alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'

# Package managers
alias brewup='brew update && brew upgrade && brew cleanup'
alias npmup='npm update -g'
alias pipup='pip list --outdated --format=freeze | cut -d= -f1 | xargs -n1 pip install -U'

# Docker
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dlog='docker logs -f'
alias dex='docker exec -it'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs -f'

# Kubernetes
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deploy'
alias kl='kubectl logs -f'
alias ke='kubectl exec -it'
alias kns='kubens'
# kctx function in functions.zsh (fzf-based)

# Terraform
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'

# Ansible
alias ap='ansible-playbook'
alias ag='ansible-galaxy'

# Misc
alias df='df -h'
alias du='du -h'
alias free='free -h'
alias psg='ps aux | grep -v grep | grep'
alias killport='function _kp(){ lsof -ti:$1 | xargs kill -9 };_kp'
alias weather='curl -s wttr.in | head -27'
alias speedtest='curl -s https://raw.githubusercontent.com/sivel/speedtest-cli/master/speedtest.py | python3 -'

# SSH / Networking
alias gdata='ssh inventum-host'
alias gdata-cf='ssh inventum-host-cf'
alias gdata-mosh='mosh inventum-host'
alias gdata-cf-mosh='mosh inventum-host-cf'
alias gtest='ssh -o ConnectTimeout=5 inventum-host "echo OK"'
alias gtest-cf='ssh -o ConnectTimeout=5 inventum-host-cf "echo OK"'
# This Mac mini — Termix target (Tailscale, personal only; NOT Gdata server)
alias macmini='ssh macmini'
alias macmini-mosh='mosh macmini'
alias mmtest='ssh -o ConnectTimeout=5 macmini "echo OK"'