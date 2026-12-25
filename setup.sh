#!/bin/bash

# Get the directory of the current script
script_dir=$(dirname "$0")

# Load environment variables from .env file in the same directory
if [ -f "$script_dir/.env" ]; then
    # Loaded inside the shell: xargs put every value on a command line, where security tools log it.
    set -a
    source "$script_dir/.env"
    set +a
else
    printf "\033[1;31m[ERROR]\033[0m .env file not found. Please ensure it exists in the script directory.\n"
fi

# This script sources all other scripts in the same directory
sh_files=($script_dir/functions/*.sh)

for file in "${sh_files[@]}"; do
    if [ "$(basename "$file")" != "$current_file" ]; then
        source "$file"
    fi
done

# Auto-register new git repos as zsh bookmarks. Silent unless it adds some.
# Must run before ~/.zshrc sources ~/.zsh_bookmarks. Add-only: never prunes.
python3 "$script_dir/automation/sync_bookmarks.py" --apply --quiet 2>/dev/null || true
