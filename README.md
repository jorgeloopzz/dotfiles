<!-- HEADERS -->
<h1 align="center">
 :rice:
  <b> 
   <i>
    ~ My configuration files ~
   </i>
  </b>
 :rice: 
</h1>

<!-- BADGES -->
<div align="center">
  <img src="https://img.shields.io/badge/MacOS-maker?style=for-the-badge&logo=apple&logoColor=%23c6d0f5&labelColor=%23232634&color=%23e5c890"> 
</div>

&nbsp;

<!-- DESKTOP PREVIEW -->
<img src="https://raw.githubusercontent.com/jorgeloopzz/dotfiles/refs/heads/mac/.screenshots/desktop.png" />

&nbsp;

# :computer: Machine

### Software

| Program           | Name                                                                                                                                      |
| ------------------ | ----------------------------------------------------------------------------------------------------------------------------------------- |
| OS                 | [Debian Trixie](https://codeberg.org/jorgeloopzz/dotfiles/src/branch/master), [macOS Tahoe](https://codeberg.org/jorgeloopzz/dotfiles/src/branch/mac)       |
| WM                 | [Amethyst](https://github.com/ianyh/Amethyst)                                                                                             |
| Terminal emulator  | [iTerm2](https://iterm2.com/)                                                                                   |
| Shell              | [Fish](https://fishshell.com/)                                                                                                            |
| Prompt             | [Starship](https://starship.rs/)                                                                                                          |
| Browser            | [Firefox](https://www.mozilla.org/en-US/firefox/new/)                                                                                     |
| File manager       | [Finder](<https://en.wikipedia.org/wiki/Finder_(software)>), [Ranger](https://github.com/jorgeloopzz/dotfiles/tree/mac/.config/ranger) |
| IDE'S              | [VSCodium](https://vscodium.com/), [Neovim](https://wiki.archlinux.org/title/Neovim)                         |
| Video/Audio player | [VLC](https://wiki.archlinux.org/title/VLC_media_player)                                                                                  |
| Torrent client     | [qBittorrent](https://www.qbittorrent.org/)                                                                                               |
| Launcher           | [Spotlight](<https://en.wikipedia.org/wiki/Spotlight_(Apple)>)                                                                            |

### Hardware

| Component    	| Name                  	|
|--------------	|-----------------------	|
| Laptop       	| Macbook Air 2020      	|
| CPU          	| Apple M1              	|
| GPU          	| Apple M1 (Integrated) 	|
| Architecture 	| arm64                 	|
| Disk space   	| 256 GB                	|
| Memory       	| 8 GB                  	|

&nbsp;

# :open_file_folder: Installation

1. Clone the repo as _bare_ repository:

```bash
git clone --bare https://codeberg.org/jorgeloopzz/dotfiles.git $HOME/dotfiles
```

2. Create this alias to manage dotfiles in the current shell scope:

```bash
alias dotfiles="/usr/bin/env git --git-dir=$HOME/dotfiles/ --work-tree=$HOME"
```

After this you can actually install dotfiles with `dotfiles pull`.

3. At this point, it's likely you stumble upon the next error when trying to switch between branches

```text
error: The following untracked working tree files would be overwritten by checkout:
  .bashrc
  .gitignore
Please move or remove them before you can switch branches.
Aborting
```

This is because your `$HOME` folder might already have some stock configuration files which would be overwritten by Git. Simply remove them, or make a backup of those files if you care. After that, switch branch and everything should be already cloned.

4. One last useful configuration would be to ignore all those untracked files in the `$HOME` folder:

```bash
dotfiles config --local status.showUntrackedFiles no
```

You're done, from now on you can now type `dotfiles` commands to add and update your dotfiles.

&nbsp;

> [!TIP]
> For more information check the [wiki](https://codeberg.org/jorgeloopzz/dotfiles/wiki)

<!-- LICENSE BADGE -->
<p align="center"><img src="https://img.shields.io/badge/LICENSE-MIT-fb542b?style=flat-square&logo=github
"/></p>

