#     ____  ___   _____ __  __
#    / __ )/   | / ___// / / /
#   / __  / /| | \__ \/ /_/ / 
#  / /_/ / ___ |___/ / __  /  
# /_____/_/  |_/____/_/ /_/   
#
# https://codeberg.org/jorgeloopzz/dotfiles

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

#-------------------#
#   ENV VARIABLES   #
#-------------------#
# Make Neovim the default editor
export EDITOR='nvim'
export VISUAL='nvim'

# Set PATH env variable in external file
# to avoid making a commit every
# time I modify it
source ~/.path_bash.sh

#-------------#
#   ALIASES   #
#-------------#
alias l="lsd -la --icon always --group-directories-first"
alias cl="clear"
alias cp="cp -i"
alias mv="mv -i"
alias fonts="fc-list : family | grep Nerd | sort | awk '{print $1 $2 $3}' | uniq"
alias remove="sudo shred -zvu"
alias update="sudo apt update ; sudo apt upgrade -y ; sudo apt autoremove -y ; sudo apt clean -y ; sudo apt autoclean -y ; cargo-install-update install-update --all ; rustup update ; flatpak update -y"
alias bashcfg="nvim $HOME/.bashrc ; source $HOME/.bashrc"

# Dotfiles aliases
alias dotfiles="/usr/bin/env git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"
alias da="dotfiles add"
alias dc="dotfiles commit -m"
alias dp="dotfiles push origin master"

# Extra personal aliases
source ~/.external-aliases.sh

#------------------------#
#   BASH CONFIGURATION   #
#------------------------#
PS1='[\u@\h \W]\$ '

# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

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

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

#---------------------#
#   STARSHIP PROMPT   #
#---------------------#
eval "$(starship init bash)"

#-----------------------#
#   INIT COLOR SCRIPT   #
#-----------------------#

# Program to draw colourful figures on terminal
# https://gitlab.com/dwt1/shell-color-scripts
colorscript random

