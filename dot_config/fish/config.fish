if status is-interactive
    set -g fish_greeting
end

fish_add_path /opt/homebrew/bin /opt/homebrew/sbin "$HOME/.local/bin"

if type -q mise
    mise activate fish | source
end

if status is-interactive
    if type -q starship
        starship init fish | source
    end
    if type -q zoxide
        zoxide init fish | source
    end
    if type -q direnv
        direnv hook fish | source
    end
end
