# ~/.bashrc
[[ $- == *i* ]] || return

# ble.sh loads first and attaches at the end
[[ -r ~/.local/share/blesh/ble.sh ]] && source -- ~/.local/share/blesh/ble.sh --attach=none

HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups
HISTTIMEFORMAT="%F %T  "
HISTIGNORE="ls:ll:la:pwd:exit:clear:history"
shopt -s histappend checkwinsize cdspell

bind "set completion-ignore-case on"
bind "set completion-map-case on"
bind "set show-all-if-ambiguous on"
bind "set colored-stats on"
bind "set mark-symlinked-directories on"

PS1='\W #|> '

cd() {
    builtin cd "$@" && pwd
}

#case $TERM in
#    *-256color) PS1='\[\e[01;32m\]\u@\h\[\e[00m\]:\[\e[01;34m\]\w\[\e[00m\]\$ ' ;;
#    *)          PS1='\u@\h:\w\$ ' ;;
#esac
#
#case $TERM in
#    xterm*|rxvt*) PS1="\[\e]0;\u@\h: \w\a\]$PS1" ;;
#esac

eval "$(dircolors -b)"

alias ls='ls --color=auto'
alias blaze='sudo eatmydata apt'

export EDITOR=vim
export VISUAL=$EDITOR

if ! shopt -oq posix && [[ -r /usr/share/bash-completion/bash_completion ]]; then
    . /usr/share/bash-completion/bash_completion
fi

# Personal settings go in this file
[[ -f ~/.bash_aliases ]] && . ~/.bash_aliases

[[ ! ${BLE_VERSION-} ]] || ble-attach
