#!/bin/bash
# check-hard-rule-1.sh — Enforce Hard Rule 1 (no reflection-based serialization).
#
# Constitution Article 20 §20.1 + ADR-005 GDScript idiom:
#   Persistence + network hot-path serialization uses JSON.stringify(dict)
#   for writes and JSON.parse_string(text) for reads. The Godot reflection
#   helpers inst_to_dict() and str_to_var() walk live object structure and
#   must not appear in Omens code — they're the pattern that regressed v1's
#   iOS AOT build.
#
# Fails CI (exit 1) on any violation.

set -euo pipefail

echo "→ Hard Rule 1 — no reflection-based serialization"

MATCH='(inst_to_dict|str_to_var)[[:space:]]*\('
STRIP_COMMENTS='^[0-9]+:[[:space:]]*#'

if [[ ! -d "engines/godot" ]]; then
    echo "  (no engines/godot/ directory — skipping)"
    exit 0
fi

violations=0
while IFS= read -r file; do
    matches=$(grep -nE "$MATCH" "$file" 2>/dev/null \
        | grep -vE "$STRIP_COMMENTS" \
        || true)
    if [[ -n "$matches" ]]; then
        echo ""
        echo "::error file=$file::Hard Rule 1 violation"
        echo "$matches" | sed 's/^/    /'
        violations=$((violations + 1))
    fi
done < <(find engines/godot -path engines/godot/addons -prune -o -name '*.gd' -type f -print)  # vendored addons are third-party, never shipped in a release build

if [[ $violations -gt 0 ]]; then
    echo ""
    echo "::error::Hard Rule 1 violations in $violations file(s)."
    echo "::error::Use JSON.stringify / JSON.parse_string — see ADR-005."
    exit 1
fi

echo "✓ Hard Rule 1 compliant — no inst_to_dict / str_to_var"
