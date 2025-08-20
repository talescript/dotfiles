# Sample .bashrc for SUSE Linux
# Copyright (c) SUSE Software Solutions Germany GmbH

# There are 3 different types of shells in bash: the login shell, normal shell
# and interactive shell. Login shells read ~/.profile and interactive shells
# read ~/.bashrc; in our setup, /etc/profile sources ~/.bashrc - thus all
# settings made here will also take effect in a login shell.
#
# NOTE: It is recommended to make language settings in ~/.profile rather than
# here, since multilingual X sessions would not work properly if LANG is over-
# ridden in every subshell.

test -s ~/.alias && . ~/.alias || true

# Bash prompt customization
DEFAULT=$PS1
# shows current directory only
PS1='\u@\W> '

# Executing composer executable scripts directly
export PATH=~/.config/composer/vendor/bin:$PATH

# Install Ruby Gems to ~/gems
export PATH="$HOME/gems/bin:$PATH"
export GEM_HOME="$HOME/gems"

export TDD_PROJECT_ROOT=/home/alexander/dev/learning/tdd-project

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
. "$HOME/.cargo/env"

# aliasing python3
alias py='python3'

# Added by `rbenv init` on Wed Aug 20 11:03:50 AM CEST 2025
eval "$(rbenv init - --no-rehash bash)"
alias config='/usr/bin/git --git-dir=/home/alexander/.cfg/ --work-tree=/home/alexander'
