#!/bin/bash
# check-uid-presence.sh — Every .gd file must have a sibling .gd.uid committed.
#
# Godot 4 generates a stable UID (uid://...) for every script resource on first
# import. The UID is stored in a sibling .uid file (e.g. splash.gd → splash.gd.uid).
# Scenes + other resources reference scripts by UID; if the .uid file isn't
# committed, a fresh clone regenerates a different UID and any by-UID reference
# silently breaks.

set -euo pipefail

echo "→ UID presence — every .gd has a sibling .gd.uid"

if [[ ! -d "engines/godot" ]]; then
    echo "  (no engines/godot/ directory — skipping)"
    exit 0
fi

missing=()
while IFS= read -r gd_file; do
    uid_file="${gd_file}.uid"
    if [[ ! -f "$uid_file" ]]; then
        missing+=("$gd_file")
    fi
done < <(find engines/godot -name '*.gd' -type f)

if [[ ${#missing[@]} -gt 0 ]]; then
    echo ""
    echo "::error::Missing .uid files for ${#missing[@]} script(s):"
    for f in "${missing[@]}"; do
        echo "  - $f  (expected: ${f}.uid)"
    done
    echo ""
    echo "::error::Open the project in Godot to generate .uid files, then commit them alongside the .gd."
    exit 1
fi

count=$(find engines/godot -name '*.gd' -type f | wc -l | tr -d ' ')
echo "✓ UID presence — $count .gd files, all have sibling .gd.uid"
