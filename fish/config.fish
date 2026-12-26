# Settings ported from ~/.bashrc and ~/.profile (login shell)

# --- PATH ---
# Later entries take precedence. Existing or missing directories are skipped.
fish_add_path --global --path ~/.local/bin
fish_add_path --global --path ~/.cargo/bin
fish_add_path --global --path ~/.local/npm-global/bin
fish_add_path --global --path ~/.opencode/bin
fish_add_path --global --path ~/.matter/bin
fish_add_path --global --path --append ~/.local/share/coursier/bin

# --- readline config location (bash, python, etc.) ---
set -gx INPUTRC ~/.config/readline/inputrc

# Interactive sessions only below
status is-interactive; or return

# --- less: view archives and other non-text files directly ---
if test -x /usr/bin/lesspipe
    set -gx LESSOPEN '| /usr/bin/lesspipe %s'
    set -gx LESSCLOSE '/usr/bin/lesspipe %s %s'
end

# --- ls colors ---
if test -x /usr/bin/dircolors
    if test -r ~/.dircolors
        dircolors -c ~/.dircolors | source
    else
        dircolors -c | source
    end
end

# --- alias ---
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias vi='nvim'

# Notify when a long-running command finishes, e.g. sleep 10; alert
function alert --description 'Notify that the previous command finished'
    set -l last_status $status
    set -l icon error
    test $last_status -eq 0; and set icon terminal
    set -l cmd (string replace -r '\s*[;&|]\s*alert\s*$' '' -- "$history[1]")
    notify-send --urgency=low -i $icon -- "$cmd"
end
