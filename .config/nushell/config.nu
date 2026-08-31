#     _   ____  _______ __  __________    __ 
#    / | / / / / / ___// / / / ____/ /   / / 
#   /  |/ / / / /\__ \/ /_/ / __/ / /   / /  
#  / /|  / /_/ /___/ / __  / /___/ /___/ /___
# /_/ |_/\____//____/_/ /_/_____/_____/_____/
#
# https://codeberg.org/jorgeloopzz/dotfiles

#---------------------#
#   	ALIASES		  #
#---------------------#
alias cl = clear
alias cp = cp -i
alias mv = mv -i
alias fonts = fc-list : family | grep Nerd | sort | awk '{print $1 $2 $3}' | uniq
alias remove = sudo shred -zvu
alias update = sudo apt update and sudo apt upgrade -y and sudo apt autoremove -y and sudo apt clean -y and sudo apt autoclean -y and cargo-install-update install-update --all and rustup update and flatpak update -y
alias dotfiles = /usr/bin/env git $"--git-dir=($env.HOME)/.dotfiles/" --work-tree=($env.HOME)
alias da = dotfiles add
alias dc = dotfiles commit -m
alias dp = dotfiles push origin master

#---------------------#
#   STARSHIP PROMPT   #
#---------------------#
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

#-----------------------#
#   INIT COLOR SCRIPT   #
#-----------------------#
# Program to draw colourful figures on terminal
# https://gitlab.com/dwt1/shell-color-scripts
colorscript random

