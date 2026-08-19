#     _   ____  _______ __  __________    __ 
#    / | / / / / / ___// / / / ____/ /   / / 
#   /  |/ / / / /\__ \/ /_/ / __/ / /   / /  
#  / /|  / /_/ /___/ / __  / /___/ /___/ /___
# /_/ |_/\____//____/_/ /_/_____/_____/_____/
#
# https://codeberg.org/jorgeloopzz/dotfiles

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

