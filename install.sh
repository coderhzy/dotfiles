#!/usr/bin/env bash
# 将 dotfiles 链接到 $HOME
set -e
DOTDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
for f in .zshrc .p10k.zsh .gitconfig; do
  [ -e "$DOTDIR/$f" ] && ln -sfn "$DOTDIR/$f" "$HOME/$f" && echo "linked ~/$f"
done
echo "完成。重开终端或执行: source ~/.zshrc"
