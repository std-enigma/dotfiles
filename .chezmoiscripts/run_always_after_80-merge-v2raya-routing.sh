#!/usr/bin/env bash
# Rebuilds ~/.config/v2raya/routingA.merged.txt from the public and private
# routing rules so the merged file can be imported into v2rayA.
set -euo pipefail

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/v2raya"
public_file="$config_dir/routingA.txt"
private_file="$config_dir/routingA.private.txt"
output_file="$config_dir/routingA.merged.txt"

if [[ ! -f "$public_file" ]]; then
    echo "!! skipping v2rayA routing merge: missing $public_file" >&2
    exit 0
fi

tmp_file="$(mktemp "$output_file.XXXXXX")"
trap 'rm -f -- "$tmp_file"' EXIT

{
    cat -- "$public_file"
    if [[ -s "$private_file" ]]; then
        if [[ -s "$public_file" && -n "$(tail -c 1 -- "$public_file")" ]]; then
            printf '\n'
        fi
        printf '\n'
        cat -- "$private_file"
    fi
} > "$tmp_file"

chmod 0600 -- "$tmp_file"
mv -f -- "$tmp_file" "$output_file"
trap - EXIT

echo ">> Merged v2rayA routing rules into $output_file (mode 0600)"
