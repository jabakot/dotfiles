# --- Colors ---
autoload -U colors && colors
setopt prompt_subst

# --- Completion (быстро) ---
autoload -Uz compinit
if [[ -f ~/.zcompdump ]]; then
  compinit -C
else
  compinit
fi

# --- History ---
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history
setopt appendhistory sharehistory hist_ignore_dups hist_ignore_space

# --- Options ---
setopt autocd
# setopt correct  # ← лучше выключить

# --- Git branch (быстрее) ---
git_branch() {
  local branch
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || return
  if [[ $branch == "main" || $branch == "master" ]]; then
    echo "%F{green}($branch)%f"
  else
    echo "%F{yellow}($branch)%f"
  fi
}

# --- Prompt ---
PROMPT=' %F{cyan}%~%f $(git_branch) %F{magenta}❯%f '

# --- Aliases ---
if [[ "$OSTYPE" == "darwin"* ]]; then
  alias ls="ls -G"
else
  alias ls="ls --color=auto"
fi

alias ll="ls -lah"
alias gs="git status"
alias glo='git log --oneline --decorate'
alias glog='git log --oneline --decorate --graph'
alias gloga='git log --oneline --decorate --graph --all'
alias gf='git fetch'
alias gcb='git checkout -b'
alias gcB='git checkout -B'

# --- zoxide ---
eval "$(zoxide init zsh)"

# --- Lazy nvm ---
export NVM_DIR="$HOME/.nvm"

nvm_lazy_load() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
}

alias node='nvm_lazy_load && node'
alias npm='nvm_lazy_load && npm'
alias npx='nvm_lazy_load && npx'
alias nvm='nvm_lazy_load && nvm'
