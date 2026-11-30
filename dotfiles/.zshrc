[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
command -v mise >/dev/null && eval "$(mise activate zsh)"

typeset -U path
path=(
  ~/.local/bin $path
)

command -v direnv >/dev/null && eval "$(direnv hook zsh)"
command -v zoxide >/dev/null && eval "$(zoxide init zsh)" && alias cd='z'
command -v atuin >/dev/null && eval "$(atuin init zsh)"
command -v starship >/dev/null && eval "$(starship init zsh)"
command -v thefuck >/dev/null && eval $(thefuck --alias)
command -v yazi >/dev/null && function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

plugins=(
  zsh-completions
  fzf-tab
  zsh-autosuggestions
  fast-syntax-highlighting
  git
)

export ZSH="$HOME/.oh-my-zsh"
[[ -r "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"

command -v eza >/dev/null && alias ls='eza --git --icons=auto'

bindkey -v
bindkey jj vi-cmd-mode
bindkey jk vi-cmd-mode

zle-keymap-select() {
	[[ $KEYMAP == vicmd ]] && printf '\e[2 q' || printf '\e[6 q'
	zle reset-prompt
}
zle-line-init() { printf '\e[6 q' }
zle -N zle-keymap-select
zle -N zle-line-init

bindkey '^e' autosuggest-accept

alias v='nvim'
alias c='clear'
alias l='eza --all --long --git --icons=auto'
alias ll='eza --long --git --icons=auto'
alias lt='eza --tree --level=2 --long --git --icons=auto'
alias lzg='lazygit'
alias lzd='lazydocker'
alias oc='opencode'
alias ghd='gh dash'
alias brewfile='brew bundle dump --force --file=$HOME/.homebrew/Brewfile'
alias nfu='nix flake update --flake ~/.tilde/nix/'
alias drs='sudo darwin-rebuild switch --flake ~/.tilde/nix#Larptop'
alias hms='home-manager switch --flake ~/.tilde/nix#Omahost'
alias mkm='cd ~/MARYKATEMAS/'
alias wm='workmux'
alias k='kubectl'
alias tf='terraform'
alias prp='purple'
alias ow='nvim "$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents/Obsidian-Wiki/"'
alias gg='git add --all . && git commit -m "$(TZ=Europe/Moscow date)"'
