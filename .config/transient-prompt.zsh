# A finished command keeps what starship-transient.toml draws; source after starship init
_transient_config=$HOME/.config/starship-transient.toml
if [[ -r $_transient_config ]]; then
  autoload -Uz add-zsh-hook add-zle-hook-widget
  setopt prompt_subst
  _prompt_full=$PROMPT _rprompt_full=$RPROMPT
  _prompt_transient='$(STARSHIP_SHELL=zsh STARSHIP_CONFIG=$_transient_config starship prompt)'
  _prompt_collapse() { PROMPT=$_prompt_transient RPROMPT=; zle .reset-prompt }
  _prompt_expand() { PROMPT=$_prompt_full RPROMPT=$_rprompt_full }
  add-zle-hook-widget line-finish _prompt_collapse
  add-zsh-hook precmd _prompt_expand
fi
