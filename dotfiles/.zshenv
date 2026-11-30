export EDITOR=nvim
export VISUAL=$EDITOR
export MANPAGER='nvim +Man!'
export KEYTIMEOUT=20

[[ -S "$HOME/.bitwarden-ssh-agent.sock" ]] && export SSH_AUTH_SOCK="$HOME/.bitwarden-ssh-agent.sock"

fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
