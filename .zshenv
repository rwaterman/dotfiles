# Language
export LANG='en_US.UTF-8'
# export LANG='ja_JP.UTF-8'

# XDG
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
[[ -d "$XDG_STATE_HOME/zsh" ]] || mkdir -p "$XDG_STATE_HOME/zsh"
[[ -d "$XDG_CACHE_HOME/zsh" ]] || mkdir -p "$XDG_CACHE_HOME/zsh"

# Editor
export EDITOR="nvim"
export VISUAL="nvim"

# Display
export COLORTERM=truecolor

# GPG
export GPG_TTY=$(tty)

# AWS
export AWS_REGION="us-east-1"
# export AWS_REGION="us-west-2"
export AWS_PAGER="" # Prevents LLMs from freezing due to AWS built-in pagination
#
# TLS: Needed for running some Python tools locally 
[[ -f /etc/ssl/cert.pem ]] && export SSL_CERT_FILE="/etc/ssl/cert.pem"

# TLS: Aikido Device Protection inspects TLS through a local CA; uv and Python need its bundle, which also holds the system roots
aikido_ca="/Library/Application Support/AikidoSecurity/EndpointProtection/run/endpoint-protection-openssl-combined-ca.pem"
[[ -f $aikido_ca ]] && export SSL_CERT_FILE="$aikido_ca"
unset aikido_ca

# Node: V8 caps the heap near 4 GB whatever the machine has; allow an eighth of RAM where that is more
if [[ ${NODE_OPTIONS-} != *max-old-space-size* ]]; then
  if [[ $OSTYPE == darwin* ]]; then
    node_heap_mb=$(( $(sysctl -n hw.memsize) / 8388608 ))
  else
    node_heap_mb=$(( $(awk '/^MemTotal:/ {print $2}' /proc/meminfo) / 8192 ))
  fi
  (( node_heap_mb > 4096 )) && export NODE_OPTIONS="${NODE_OPTIONS:+$NODE_OPTIONS }--max-old-space-size=$node_heap_mb"
  unset node_heap_mb
fi

# PATH
typeset -U path
path=($HOME/.local/bin $path)
[[ $OSTYPE == darwin* ]] && path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
