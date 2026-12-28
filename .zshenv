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
if [[ $OSTYPE == linux* ]]; then
  export AWS_REGION="us-west-2"
else
  export AWS_REGION="us-east-1"
fi
export AWS_PAGER="" # Prevents LLMs from freezing due to AWS built-in pagination

# Man pages: render through bat while preserving the system formatter output
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
#
# TLS: Needed for running some Python tools locally 
[[ -f /etc/ssl/cert.pem ]] && export SSL_CERT_FILE="/etc/ssl/cert.pem"
# TLS: Aikido Device Protection inspects TLS through a local CA; Node and npm need its bundle
aikido_node_ca="/Library/Application Support/AikidoSecurity/EndpointProtection/run/endpoint-protection-node-combined-ca.pem"
[[ -f $aikido_node_ca ]] && export NODE_EXTRA_CA_CERTS="$aikido_node_ca"
unset aikido_node_ca

# TLS: Aikido Device Protection inspects TLS through a local CA; uv and Python need its bundle, which also holds the system roots
aikido_ca="/Library/Application Support/AikidoSecurity/EndpointProtection/run/endpoint-protection-openssl-combined-ca.pem"
[[ -f $aikido_ca ]] && export SSL_CERT_FILE="$aikido_ca"
unset aikido_ca

# Node: a Node process runs out of memory at about 4 GB of heap by default, even on a machine with far more RAM.
# Raise that limit to 1/8 of RAM (16 GB on a 128 GB machine). Machines with 32 GB or less keep the default.
if [[ ${NODE_OPTIONS-} != *max-old-space-size* ]]; then
  if [[ $OSTYPE == darwin* ]]; then
    node_memory_bytes=$(sysctl -n hw.memsize 2>/dev/null) || node_memory_bytes=0
    [[ $node_memory_bytes == <-> ]] || node_memory_bytes=0
    node_heap_mb=$(( node_memory_bytes / 8388608 ))
  else
    node_memory_kb=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo)
    [[ $node_memory_kb == <-> ]] || node_memory_kb=0
    node_heap_mb=$(( node_memory_kb / 8192 ))
  fi
  (( node_heap_mb > 4096 )) && export NODE_OPTIONS="${NODE_OPTIONS:+$NODE_OPTIONS }--max-old-space-size=$node_heap_mb"
  unset node_heap_mb
fi

# PATH: ~/bin holds the stowed bin/ scripts
typeset -U path
path=($HOME/bin $HOME/.local/bin $path)
[[ $OSTYPE == darwin* ]] && path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
# Rust: rustup's env file puts ~/.cargo/bin on PATH; machines without Rust skip it
[[ -f $HOME/.cargo/env ]] && . "$HOME/.cargo/env"
