# A finished one-line command keeps a plain user@host:dir line; source at the end of .bashrc
if [[ $- == *i* ]] && (( BASH_VERSINFO[0] * 100 + BASH_VERSINFO[1] >= 404 )); then
  _prompt_width() {
    local text=$1
    while [[ $text == *$'\001'*$'\002'* ]]; do text=${text%%$'\001'*}${text#*$'\002'}; done
    echo ${#text}
  }
  _prompt_seen() { _prompt_history=$(HISTTIMEFORMAT='' history 1); }
  _prompt_collapse() {
    local entry drawn=${PS1@P} columns=${COLUMNS:-$(tput cols)} user='\u' host='\h' dir='\w' colour='38;5;245' sign='$'
    (( EUID == 0 )) && colour='1;38;5;196' sign='#'
    entry=$(HISTTIMEFORMAT='' history 1)
    [[ $entry != "$_prompt_history" && $entry != *$'\n'* && $entry =~ ^\ *[0-9]+[*\ ]\ (.*)$ ]] || return 0
    [[ $drawn == *$'\n'* && ${drawn%$'\n'*} != *$'\n'* ]] || return 0
    (( $(_prompt_width "${drawn%$'\n'*}") <= columns )) || return 0
    (( $(_prompt_width "${drawn##*$'\n'}") + ${#BASH_REMATCH[1]} < columns )) || return 0
    printf '\e[2A\r\e[J\e[%sm%s\e[0;38;5;240m@\e[38;5;245m%s\e[38;5;240m:\e[38;5;39m%s\e[0m %s %s\n\e[0m' \
      "$colour" "${user@P}" "${host@P}" "${dir@P}" "$sign" "${BASH_REMATCH[1]}"
  }
  PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND;}_prompt_seen"
  PS0="${PS0-}"'$(_prompt_collapse)'
fi
