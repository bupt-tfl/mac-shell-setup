# Homebrew paths differ between Apple Silicon and Intel Macs.
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Match the aliases used in zsh.
alias python="python3"
alias ll="ls -alh"
alias gs="git status"
alias gc="git commit"
alias gp="git push"

# Enable fzf key bindings and completion when installed.
if command -v fzf >/dev/null 2>&1; then
  FZF_BASE="$(brew --prefix fzf 2>/dev/null)"
  [[ -f "$FZF_BASE/shell/key-bindings.bash" ]] && source "$FZF_BASE/shell/key-bindings.bash"
  [[ -f "$FZF_BASE/shell/completion.bash" ]] && source "$FZF_BASE/shell/completion.bash"
fi
