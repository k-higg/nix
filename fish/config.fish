# Editor
set -gx EDITOR nvim
set -gx VISUAL nvim

# Development Environment
set -gx GOPATH $HOME/go
fish_add_path $GOPATH/bin
fish_add_path $HOME/.local/bin

# Startship Prompt
starship init fish | source
