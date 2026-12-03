# Dotfiles

My personal dotfiles.

## Usage

You can use GNU's [Stow](https://www.gnu.org/software/stow/) to easily link files into place.

It's easy to link only the config files you care about:

```bash
stow vim  # links dotfiles/vim/.vimrc -> $HOME/.vimrc
stow tmux # links dotfiles/tmux/.config/tmux/tmux.conf -> $HOME/.config/tmux/tmux.conf
..
```
