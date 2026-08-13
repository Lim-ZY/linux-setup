#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# Limit number of directory levels
export PROMPT_DIRTRIM=2

alias ls='ls --color=auto'
alias ll='ls -alF'
alias grep='grep --color=auto'
alias ga='git add .'
alias gs='git status'
alias gc='git commit -m '
alias socvpn="sudo openfortivpn webvpn.comp.nus.edu.sg --saml-login --set-dns=1 --use-resolvconf=1"
alias whisper-cli="~/whisper.cpp/build/bin/whisper-cli"

PS1='[\u@\h \w]\$ '

mkcd()
{
    mkdir "$1" && cd "$1";
}

y()
{
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}
