#     _______________ __  __
#    / ____/  _/ ___// / / /
#   / /_   / / \__ \/ /_/ / 
#  / __/ _/ / ___/ / __  /  
# /_/   /___//____/_/ /_/   
#
# https://codeberg.org/jorgeloopzz/dotfiles

if status is-interactive

	## DISABLE GREETING ##
	set -U fish_greeting

	## MAKE NEOVIM DEFAULT IDE ##
	export EDITOR='nvim'
	export VISUAL='nvim'

	## ALIASES ##
	alias l="lsd -la --icon always --group-directories-first"
	alias cl="clear"
	alias cp="cp -i"
	alias mv="mv -i"
	alias fonts="fc-list : family | grep Nerd | sort | awk '{print $1 $2 $3}' | uniq"
	alias remove="sudo shred -zu"
	alias update="sudo apt update ; sudo apt upgrade -y ; sudo apt autoremove -y ; sudo apt clean -y ; sudo apt autoclean -y ; cargo-install-update install-update --all ; rustup update ; flatpak update -y"
	alias fishcfg="nvim $HOME/.config/fish/config.fish && source $HOME/.config/fish/config.fish"

	# DOTFILES ALIASES
	alias dotfiles="/usr/bin/env git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"
	alias da="dotfiles add"
	alias dc="dotfiles commit -m"
	alias dp="dotfiles push origin master"

	# LOAD PERSONAL ALIASES
	source ~/.external-aliases.sh

	##   PATH   ##
	# Set PATH env variable in external file
	# to avoid making a commit every
	# time I modify it
	source ~/.path_fish.sh

	## INIT SCRIPT ##
	# Program to draw colourful figures on terminal
    # https://gitlab.com/dwt1/shell-color-scripts
	colorscript random

	## SETTING THE STARSHIP PROMPT ##
	starship init fish | source

end
