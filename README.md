# Dotfiles

My personal Linux configuration, built to boost productivity.

## Setup

| Component       | Tool                                       |
| --------------- | ------------------------------------------ |
| Shell           | [fish](https://fishshell.com/)             |
| Terminal        | [kitty](https://sw.kovidgoyal.net/kitty/)  |
| Editor          | [Neovim](https://neovim.io/)               |
| Window manager  | [niri](https://niri-wm.github.io/)         |
| Desktop shell   | [Dux](https://duxlabs.dev/)                |

### CLI Tools and Apps

- [atuin](https://atuin.sh/): shell history
- [yazi](https://yazi-rs.github.io/): terminal file manager
- [eza](https://eza.rocks/): modern replacement for `ls`
- [bat](https://github.com/sharkdp/bat): `cat` with syntax highlighting
- [zathura](https://pwmt.org/projects/zathura/): document viewer

My icons and themes are included as well.

## Competitive Programming

My Neovim setup is tailored primarily to competitive programming in C++. All my templates and snippets are in [cpp.snippets](.config/nvim/snippets/cpp.snippets).

## Installation

Make sure [GNU Stow](https://www.gnu.org/software/stow/) is installed, then run:

```bash
cd ~
git clone https://github.com/youssef579/.dotfiles.git
cd ~/.dotfiles
stow .  # creates the symbolic links
```
