if status is-interactive
# Commands to run in interactive sessions can go here
    set -g fish_greeting "" # Disable the intro message
end

# Environment Variables
set -gx EDITOR antigravity
set -gx PATH $PATH $HOME/.local/bin

# Useful Aliases
alias ls='ls --color=auto'
alias ll='ls -lh'
alias code='antigravity'
alias g='git'

# Gruvbox Color Palette (Optional)
set -U fish_color_normal ebdbb2
set -U fish_color_command b8bb26
set -U fish_color_quote d79921
set -U fish_color_redirection d3869b
set -U fish_color_end fabd2f
set -U fish_color_error fb4934

# Starship
starship init fish | source

if status is-interactive
    keychain --eval --agents ssh id_ed25519 | source
end

