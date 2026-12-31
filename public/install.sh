#!/usr/bin/env bash
# Usage: curl -fsSL https://hikari.itotsum.com/install.sh | bash
# Appends the hikari function to ~/.bashrc, once. Existing lines are never edited.
set -eu

main() {
    rc="$HOME/.bashrc"
    block='# >>> hikari >>>
function hikari() {
    sudo apt update
    sudo apt -y upgrade
    sudo apt -y dist-upgrade
    sudo apt -y autoremove
    sudo apt -y autoclean
}
# <<< hikari <<<'

    if ! command -v apt-get >/dev/null 2>&1; then
        echo "hikari: apt not found. Nothing was changed." >&2
        exit 1
    fi

    current=""
    if [ -e "$rc" ]; then current="$(cat "$rc")"; fi

    if [[ "$current" == *"$block"* ]]; then
        echo "hikari: already installed. Nothing was changed."
    else
        printf '\n%s\n' "$block" >> "$rc"
        echo "hikari: added to $rc"
    fi
    echo "Run: source ~/.bashrc && hikari"
}

# Runs only once the whole file has arrived.
main "$@"
