#!/bin/bash

program_exists() {
    type "$1" >/dev/null 2>&1
}

# Aliases
alias vim='nvim'
alias vimconfig='cd ~/.config/nvim; nvim init.vim'
alias zshconfig='nvim ~/.zshrc'
alias tmuxconfig='nvim ~/.tmux.conf.local'
alias p10kconfig='nvim ~/.p10k.zsh'
alias hack='cd ~/documents/programming'
alias aj='hack && cd autonomic-jump/challenges'
alias aj-f='aj && cd practice/fortran'
alias ajgo='aj-go'
alias fluid-go='cd $HOME/documents/programming/fluidattacks'
alias ajset='aj-set'
if program_exists "eza"; then
    alias ls='eza --icons'
    alias tree='eza --icons -T'
fi
if program_exists "bat"; then
    alias cat='bat'
fi
if program_exists "trash"; then
    alias rm='trash'
fi
alias please="sudo"
alias thanks="exit"
alias zupdate='sudo aptitude update'
alias xupgrade='sudo aptitude upgrade'
alias cmatrix='cmatrix -C red -s -u 9'
alias create-app="~/.config/create-app/create_app.sh"
alias javafx="~/.scripts/javafx.sh"
alias screen='~/screen'
alias ohmyzsh="nvim ~/.oh-my-zsh"
alias prp='pipenv run python3'

# WSL only aliases
if [[ -r /proc/version ]] && grep -q Microsoft /proc/version 2>/dev/null; then
    alias files='cd /mnt/d/Files'
    alias hack='cd /mnt/d/Files/Programming'
    alias powershell='powershell.exe'
    alias python='python.exe'
    alias winterconfig='nvim /mnt/c/Users/Galvan/AppData/Local/Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json'
    # copy on WSL
    alias copy="clip.exe"
    alias paste="powershell.exe Get-Clipboard"
else
    # copy on linux
    alias copy="xclip -sel clip"
    alias paste="xclip -sel clip -o"
fi

alias di="docker images"
alias compose="docker-compose"
alias gradlew="./gradlew"
alias rofi="~/.config/rofi/launchers/colorful/launcher.sh"
alias rrofi="rofi -show run -i -show-icons"
alias drofi="rofi -modi drun -show drun -i -show-icons"
alias apt="aptitude"
alias gst="git status"
alias lstack="localstack"
alias awss="aws --endpoint-url=http://localhost:4566"
alias csi="csharprepl"
alias .net="dotnet"
alias dotnew="dotnet new"
alias ef="dotnet ef"
alias actions="$HOME/Documents/Programming/Projects/actions/actions-runner/run.sh"
alias check-end="notify-send -i face-wink \"Finished\""
alias create-app=~/.config/create-app/create_app.sh
