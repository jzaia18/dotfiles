#
# ~/.zshrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Prompt: user@host:dir$
PROMPT='%B%F{green}%n@%m%f%b:%B%F{blue}%~%f%b%(!.#.$) '

# Window title: user@host: dir
precmd() { print -Pn "\e]0;%n@%m: %~\a" }

# Completion
autoload -Uz compinit && compinit

# History (like bash's ignoreboth + histappend)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

# Keys: Fn+Delete deletes forward instead of printing ~
bindkey '^[[3~' delete-char

# Colours (GNU coreutils)
if command -v dircolors >/dev/null; then
  [[ -r ~/.dircolors ]] && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
fi
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# some more ls aliases
alias ll='ls -alFh'
alias la='ls -A'
alias l='ls -CF'

# Alias and function definitions
[ -f ~/.bash_aliases ] && . ~/.bash_aliases
[ -f ~/.bash_functions ] && . ~/.bash_functions

# export VISUAL=emacs
export EDITOR=nano
