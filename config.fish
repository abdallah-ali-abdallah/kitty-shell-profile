if status is-interactive
    # Commands to run in interactive sessions can go here
    alias e='exit'
    alias c='clear'
    alias u='brew upgrade'

    # Git aliases
    alias g='git'
    alias gs='git status'
    alias ga='git add'
    alias gc='git commit'
    alias gp='git push'
    alias gl='git log --oneline -10'
    alias gd='git diff'

    # Dev shortcuts
    alias ll='ls -la'
    alias ..='cd ..'
    alias ...='cd ../..'

    # Kitty specific
    alias icat='kitty +kitten icat'
    alias kdiff='kitty +kitten diff'
    alias kssh='kitty +kitten ssh'

    # Initialize Starship prompt
    starship init fish | source

    # fzf integration
    fzf --fish | source
end

# Kitty shell integration
if set -q KITTY_INSTALLATION_DIR
    set --global KITTY_SHELL_INTEGRATION enabled
    source "$KITTY_INSTALLATION_DIR/shell-integration/fish/vendor_conf.d/kitty-shell-integration.fish"
    set --prepend fish_complete_path "$KITTY_INSTALLATION_DIR/shell-integration/fish/vendor_completions.d"
end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/abdallah/.lmstudio/bin
# End of LM Studio CLI section

export PATH="$HOME/.local/bin:$PATH"
