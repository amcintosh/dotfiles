#!/bin/zsh

# General ZSH options.
# enable case insensitive globbing
setopt NO_CASE_GLOB

OS_NAME=$(uname -s)
OS_ARCH=$(uname -m)

BREW_PREFIX=''
if [[ "$OS_NAME" = "Darwin" && "$OS_ARCH" = "arm64" ]]; then
    BREW_PREFIX=`/opt/homebrew/bin/brew --prefix`
fi
if [[ "$OS_NAME" = "Darwin" && "$OS_ARCH" = "x86_64" ]]; then
    BREW_PREFIX=`/usr/local/bin/brew --prefix`
fi

export DOTFILES_DIR="$HOME/.dotfiles"

# Load relevant section files
for f in $DOTFILES_DIR/section/*
do
    source $f
done

# Include autosuggestsion
source $HOME/.config/zsh-autosuggestions/zsh-autosuggestions.zsh

export PS1="%{$(tput setaf 1)%}[%{$(tput setaf 2)%}%n%{$(tput setaf 5)%}@%{$(tput setaf 4)%}%m %{$(tput setaf 5)%}%~%{$(tput setaf 1)%}]%{$(tput setaf 7)%}"'%(!.#.$) '"%{$(tput sgr0)%}"

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi
if command -v thefuck >/dev/null 2>&1; then
    eval "$(thefuck --alias)"
fi
