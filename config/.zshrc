export ZSH="$HOME/.oh-my-zsh"
zstyle ':omz:update' mode disabled

plugins=(
  git
  fzf
  zoxide
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

ag() {
  alias | grep -i -- "$1"
}

alias repos='cd "$HOME/Developer/repos"'
alias dl='cd "$HOME/Downloads"'
alias dt='cd "$HOME/Desktop"'
alias npmls='npm list -g --depth=0'
alias l='ls -lh'
alias nq='networkQuality'
alias trc='tree -d -L 3 "$HOME/Developer/repos"'
alias oif='open -a Finder .'
alias src='source "$HOME/.zshrc"'
alias zshc='nano "$HOME/.zshrc"'
alias zshb='cp "$HOME/.zshrc" "$HOME/.zshrc.bak"'
alias upbrew='brew update && brew upgrade && brew cleanup && brew doctor'
alias upomz='omz update'

eval "$(starship init zsh)"
