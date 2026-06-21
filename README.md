# dotfiles

My dotfiles.

## Install

```bash
git clone <repo-url> ~/.dotfiles
cd ~/.dotfiles
chmod +x install.sh
./install.sh
```

Or symlink individual files manually.

## Updating Brewfile

```bash
brew bundle dump --file=homebrew/Brewfile --force
```
