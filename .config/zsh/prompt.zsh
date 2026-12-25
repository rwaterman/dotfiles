# Prevent Python virtualenv from polluting the prompt
export VIRTUAL_ENV_DISABLE_PROMPT=1

if have oh-my-posh; then
  eval "$(oh-my-posh init zsh --config "$HOME/.config/oh-my-posh/theme.yaml")"
elif have starship; then
  eval "$(starship init zsh)"
fi
