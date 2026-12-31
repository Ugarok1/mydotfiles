#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias hibernate='sudo systemctl hibernate'
alias ls='ls -a --color=auto'
alias grep='grep --color=auto'
alias vim='nvim'
alias p='sudo pacman'
alias Userv='ssh myka@192.168.0.114'
alias userv='ssh myka@2a02:2788:58:f2:227:853c:5031:78eb'
alias padm='sudo -u postgres psql'
PS1='[\u@\h \W]\$ '
export YAD_OPTIONS
export EDITOR=nvim
export VISUAL=$EDITOR
export PATH="$HOME/.local/bin:$PATH:$HOME/go/bin:$HOME/.cargo/bin"
