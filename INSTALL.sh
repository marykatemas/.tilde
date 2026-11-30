#!/usr/bin/env bash

set -euo pipefail

if [[ "$(uname -s)" == Darwin ]]; then
	if ! xcode-select -p; then
		sudo xcode-select --install
	fi
	if ! pkgutil --pkg-info com.apple.pkg.RosettaUpdateAuto; then
		sudo softwareupdate --install-rosetta --agree-to-license
	fi
	if ! command -v brew; then
		sudo -v
		/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
		eval "$(/opt/homebrew/bin/brew shellenv)"
	fi
	brew analytics off
fi
if ! command -v nix; then
	curl -fsSL https://install.determinate.systems/nix | sh -s -- install
	. "/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"
fi

nix shell nixpkgs#git nixpkgs#git-crypt --command bash -c '
if [[ -e "$HOME/.tilde" ]]; then
  mv "$HOME/.tilde" "$HOME/.tilde.bak.$(date +%Y%m%d-%H%M%S)"
fi &&
git clone https://github.com/marykatemas/.tilde.git "$HOME/.tilde" &&
cd "$HOME/.tilde" &&
read -r -p "Enter absolute path to git-crypt key: " KEY < /dev/tty &&
git-crypt unlock "$KEY" &&
git submodule update --init --recursive
'

nix shell nixpkgs#git --command bash -c '
ZSH="$HOME/.oh-my-zsh"
if [[ ! -d "$ZSH" ]]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
for p in zsh-users/zsh-autosuggestions Aloxaf/fzf-tab zdharma-continuum/fast-syntax-highlighting zsh-users/zsh-completions; do
	if [[ ! -d "$ZSH/custom/plugins/${p##*/}" ]]; then
		git clone --depth=1 "https://github.com/$p.git" "$ZSH/custom/plugins/${p##*/}"
	fi
done
'

mkdir -p "$HOME/MARYKATEMAS"
mkdir -p "$HOME/Active"
mkdir -p "$HOME/Inactive"

bash ~/.tilde/scripts/symlinks.sh

if [[ "$(uname -s)" == Darwin ]]; then
	sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/.tilde/nix#Larptop
	# brew bundle install --file ~/.tilde/dotfiles/.homebrew/Brewfile
else
	nix run home-manager/master -- switch --flake ~/.tilde/nix#Omahost
fi

if command -v mise; then
	mise bootstrap
	export PATH="$HOME/.local/share/mise/shims:$PATH"
fi

if [[ "$(uname -s)" == Darwin ]]; then
	if command -v skhd; then
		skhd --start-service
	fi

	if command -v sketchybar && command -v brew; then
		brew services start sketchybar
	fi

	if [[ -d /Applications/Nuclear.app ]]; then
		sudo xattr -r -d com.apple.quarantine /Applications/Nuclear.app
	fi

	if [[ -d /Applications/TeamSpeak.app ]]; then
		sudo xattr -r -d com.apple.quarantine /Applications/TeamSpeak.app
	fi
fi

if command -v gh; then
	gh extension install dlvhdr/gh-dash
fi

if command -v obsidian-wiki; then
	obsidian-wiki setup
fi

if command -v workmux; then
	workmux setup
fi

if command -v hunk && command -v npx; then
	npx skills add modem-dev/hunk -g --skill hunk-review
fi

if command -v pwsh; then
	pwsh -NoLogo -NoProfile -NonInteractive -Command 'if (-not (Get-Module -ListAvailable -Name PSScriptAnalyzer)) { Install-Module -Name PSScriptAnalyzer -Scope CurrentUser -Force }'
fi
