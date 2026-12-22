export BAT_THEME="Catppuccin Mocha"
export EDITOR="micro"
export MICRO_TRUECOLOR=1

#   Nix
alias chan="sudo nix-channel --list"
alias clean="dg && ncg"
alias dg="sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +5"
alias hm="yazi $HOME/.config/home-manager/"
alias hms="home-manager switch"
alias ncg="sudo nix-collect-garbage"
alias nrd="nixos-rebuild dry-build"
alias nrs="sudo nixos-rebuild switch"
alias update="sudo nixos-rebuild switch --upgrade"

#   UTILS
alias batz="bat $HOME/.zshrc"
alias c="clear"
alias cdc="yazi $HOME/.config/"
alias cds="yazi $HOME/.scripts/"
alias cdt="cd $HOME/Téléchargements"
alias conf="micro /etc/nixos/configuration.nix"
alias ff="fastfetch"
alias fm="yazi"
alias ls="eza --icons --group-directories-first"
alias rm="trash -v"
alias svl="systemctl list-unit-files --state=enabled"
alias window="mmsg get all-clients | jq ."
alias wipe="cliphist wipe && rm -r $HOME/.cache/cliphist/db"
alias zshrc="micro $HOME/.zshrc && source $HOME/.zshrc"

## History file for zsh
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS

bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word  
bindkey '^[[1;5D' backward-word  

eval "$(starship init zsh)"
