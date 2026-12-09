# rc/functions.zsh — custom shell functions

# Mkcd: create dir and cd
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Extract: universal archive extractor
extract() {
  if [[ -f $1 ]]; then
    case $1 in
      *.tar.bz2)   tar xjf "$1" ;;
      *.tar.gz)    tar xzf "$1" ;;
      *.bz2)       bunzip2 "$1" ;;
      *.rar)       unrar x "$1" ;;
      *.gz)        gunzip "$1" ;;
      *.tar)       tar xf "$1" ;;
      *.tbz2)      tar xjf "$1" ;;
      *.tgz)       tar xzf "$1" ;;
      *.zip)       unzip "$1" ;;
      *.Z)         uncompress "$1" ;;
      *.7z)        7z x "$1" ;;
      *.xz)        tar xf "$1" ;;
      *)           echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Compress: create archive
compress() {
  if [[ -n $1 ]]; then
    case $1 in
      *.tar.bz2)   tar cjf "$1" "${@:2}" ;;
      *.tar.gz)    tar czf "$1" "${@:2}" ;;
      *.tar.xz)    tar cJf "$1" "${@:2}" ;;
      *.zip)       zip -r "$1" "${@:2}" ;;
      *.7z)        7z a "$1" "${@:2}" ;;
      *)           echo "Unknown archive format: $1" ;;
    esac
  else
    echo "Usage: compress <archive> <files...>"
  fi
}

# Gh: open github repo in browser
gh() {
  if [[ -n $1 ]]; then
    open "https://github.com/$1"
  else
    local url=$(git config --get remote.origin.url 2>/dev/null)
    if [[ -n $url ]]; then
      url=${url#git@github.com:}
      url=${url#https://github.com/}
      url=${url%.git}
      open "https://github.com/$url"
    else
      echo "Not a git repo or no remote"
    fi
  fi
}

# Cdf: cd to git root
cdf() {
  local root=$(git rev-parse --show-toplevel 2>/dev/null)
  [[ -n $root ]] && cd "$root" || echo "Not in a git repo"
}

# Fzf-git: fuzzy git operations
fgb() {
  local branch=$(git branch --all | fzf --height 40% --reverse | sed 's/^[ *]*//' | sed 's/ .*//')
  [[ -n $branch ]] && git checkout "$branch"
}

fgl() {
  git log --oneline -50 | fzf --height 40% --reverse --preview 'git show --color=always {1}' | cut -d' ' -f1 | xargs -r git show
}

# Fzf-kill: fuzzy kill process
fk() {
  local pid=$(ps -ef | sed 1d | fzf -m --height 40% --reverse | awk '{print $2}')
  [[ -n $pid ]] && echo $pid | xargs kill -${1:-9}
}

# Fzf-docker: fuzzy docker commands
fdps() {
  local container=$(docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | fzf --height 40% --reverse | awk '{print $1}')
  [[ -n $container ]] && docker exec -it "$container" sh
}

# Project finder
proj() {
  local dir=$(find ~/Volumes/Workspace/Projects -maxdepth 2 -type d -name '.git' 2>/dev/null | sed 's|/.git||' | fzf --height 40% --reverse)
  [[ -n $dir ]] && cd "$dir"
}

# Cheat sheet for commands
cheat() {
  curl -s "https://cheat.sh/$1" | less
}

# Tmux sessionizer
ts() {
  if [[ -n $1 ]]; then
    tmux new-session -A -s "$1"
  else
    local session=$(tmux list-sessions -F '#{session_name}' 2>/dev/null | fzf --height 40% --reverse)
    [[ -n $session ]] && tmux attach -t "$session"
  fi
}

# Python HTTP server
serve() {
  python3 -m http.server "${1:-8000}"
}

# JSON pretty print
json() {
  if [[ -t 0 ]]; then
    python3 -m json.tool "$1" | bat --language=json
  else
    python3 -m json.tool | bat --language=json
  fi
}

# YAML to JSON
y2j() {
  python3 -c 'import sys, yaml, json; json.dump(yaml.safe_load(sys.stdin), sys.stdout, indent=2)' | bat --language=json
}

# Base64 encode/decode
b64e() { echo -n "$1" | base64; }
b64d() { echo -n "$1" | base64 -d; }

# URL encode/decode
urlencode() { python3 -c "import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))" "$1"; }
urldecode() { python3 -c "import urllib.parse, sys; print(urllib.parse.unquote(sys.argv[1]))" "$1"; }

# UUID
uuid() { python3 -c "import uuid; print(uuid.uuid4())"; }

# Time command with human output
timeh() {
  /usr/bin/time -h "$@"
}

# Backup file with timestamp
bak() {
  cp "$1" "$1.$(date +%Y%m%d-%H%M%S).bak"
}

# Find large files
bigfiles() {
  find . -type f -size +100M 2>/dev/null | xargs ls -lh | sort -k5 -hr | head -20
}

# Git ignore generator
gi() {
  curl -sL "https://www.toptal.com/developers/gitignore/api/$1"
}

# AWS profile switcher (if awscli configured)
aws-profile() {
  export AWS_PROFILE=$(aws configure list-profiles | fzf --height 40% --reverse)
  echo "AWS_PROFILE=$AWS_PROFILE"
}

# Kubernetes context switcher
kctx() {
  kubectl config use-context $(kubectl config get-contexts -o name | fzf --height 40% --reverse)
}

# Color test
colortest() {
  for i in {0..255}; do
    print -Pn "%K{$i}  %k%F{$i}${(l:3::0:)i}%f " ${${(M)$((i%16)):#15}#+$'\n'}
  done
}

# Reload zsh config
szsh() {
  exec zsh
}