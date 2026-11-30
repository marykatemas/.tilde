#!/usr/bin/env bash

set -euo pipefail

symlink() {
	local src="$1"
	local dst="$2"
	if [ ! -e "$src" ]; then
		echo "  [skip] $src"
		return 0
	fi
	src="$(cd "$(dirname "$src")" && pwd)/$(basename "$src")"
	if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
		return 0
	fi
	mkdir -p "$(dirname "$dst")"
	if [ -e "$dst" ] && [ ! -L "$dst" ]; then
		local backup="${dst}.bak.$(date +%Y%m%d-%H%M%S)"
		echo "  [backup] $dst -> $backup"
		mv "$dst" "$backup"
	fi
	ln -sfn "$src" "$dst"
	echo "  [symlink] $src -> $dst"
}

if [[ "$(uname -s)" == Darwin ]]; then
	symlink "$HOME/.tilde/dotfiles/clock-rs" "$HOME/Library/Application Support/clock-rs"
	symlink "$HOME/.tilde/dotfiles/lazygit" "$HOME/Library/Application Support/lazygit"
	symlink "$HOME/.tilde/dotfiles/lazydocker" "$HOME/Library/Application Support/lazydocker"
	symlink "$HOME/.tilde/dotfiles/.homebrew" "$HOME/.homebrew"
	symlink "$HOME/.tilde/dotfiles/aerospace" "$HOME/.config/aerospace"
	symlink "$HOME/.tilde/dotfiles/sketchybar" "$HOME/.config/sketchybar"
	symlink "$HOME/.tilde/dotfiles/borders" "$HOME/.config/borders"
	symlink "$HOME/.tilde/dotfiles/omniwm" "$HOME/.config/omniwm"
	symlink "$HOME/.tilde/dotfiles/skhd" "$HOME/.config/skhd"
	symlink "$HOME/.tilde/dotfiles/bettercmdtab" "$HOME/.config/bettercmdtab"
	symlink "$HOME/.tilde/dotfiles/karabiner" "$HOME/.config/karabiner"
else
	symlink "$HOME/.tilde/dotfiles/clock-rs" "$HOME/.config/clock-rs"
	symlink "$HOME/.tilde/dotfiles/lazygit" "$HOME/.config/lazygit"
	symlink "$HOME/.tilde/dotfiles/lazydocker" "$HOME/.config/lazydocker"
fi

if command -v omarchy; then
	symlink "$HOME/.tilde/dotfiles/omarchy/omarchy" "$HOME/.config/omarchy"
	symlink "$HOME/.tilde/dotfiles/omarchy/hypr" "$HOME/.config/hypr"
fi

symlink "$HOME/.tilde/dotfiles/.atuin" "$HOME/.atuin"
symlink "$HOME/.tilde/dotfiles/starship.toml" "$HOME/.config/starship.toml"
symlink "$HOME/.tilde/dotfiles/obsidian-wiki" "$HOME/.config/obsidian-wiki"
symlink "$HOME/.tilde/dotfiles/btop" "$HOME/.config/btop"
symlink "$HOME/.tilde/dotfiles/gh" "$HOME/.config/gh"
symlink "$HOME/.tilde/dotfiles/gh-dash" "$HOME/.config/gh-dash"
symlink "$HOME/.tilde/dotfiles/ghostty" "$HOME/.config/ghostty"
symlink "$HOME/.tilde/dotfiles/git" "$HOME/.config/git"
symlink "$HOME/.tilde/dotfiles/glab-cli" "$HOME/.config/glab-cli"
symlink "$HOME/.tilde/dotfiles/htop" "$HOME/.config/htop"
symlink "$HOME/.tilde/dotfiles/hunk" "$HOME/.config/hunk"
symlink "$HOME/.tilde/dotfiles/k9s" "$HOME/.config/k9s"
symlink "$HOME/.tilde/dotfiles/mise" "$HOME/.config/mise"
symlink "$HOME/.tilde/dotfiles/nvim" "$HOME/.config/nvim"
symlink "$HOME/.tilde/dotfiles/opencode" "$HOME/.config/opencode"
symlink "$HOME/.tilde/dotfiles/television" "$HOME/.config/television"
symlink "$HOME/.tilde/dotfiles/tmux" "$HOME/.config/tmux"
symlink "$HOME/.tilde/dotfiles/yazi" "$HOME/.config/yazi"
symlink "$HOME/.tilde/dotfiles/workmux" "$HOME/.config/workmux"
symlink "$HOME/.tilde/dotfiles/direnv" "$HOME/.config/direnv"
symlink "$HOME/.tilde/dotfiles/sesh" "$HOME/.config/sesh"
symlink "$HOME/.tilde/dotfiles/purple" "$HOME/.config/purple"

symlink "$HOME/.tilde/dotfiles/.ssh" "$HOME/.ssh"

symlink "$HOME/.tilde/dotfiles/.zshenv" "$HOME/.zshenv"
symlink "$HOME/.tilde/dotfiles/.zshrc" "$HOME/.zshrc"
symlink "$HOME/.tilde/dotfiles/.zprofile" "$HOME/.zprofile"

symlink "$HOME/.tilde/Wallpapers" "$HOME/Wallpapers"
