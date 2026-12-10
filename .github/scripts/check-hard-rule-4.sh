#!/bin/bash
# check-hard-rule-4.sh — Enforce Hard Rule 4 (no raw RNG outside RngService).
#
# Constitution Article 20 §20.1 + ADR-005 GDScript idiom:
#   All randomness in Omens routes through Rng.stream(name).randi(). Direct
#   randi()/randf()/randf_range()/randfn()/RandomNumberGenerator.new() calls
#   outside engines/godot/scripts/core/rng.gd are forbidden.
#
# Correct pattern (allowed anywhere):
#   var rng := Rng.stream(&"loot")
#   var n := rng.randi()                 ← method call on a stream is fine
#
# Forbidden pattern (fails outside rng.gd):
#   var n := randi()                     ← bare global randi()
#   var g := RandomNumberGenerator.new() ← bypassing the service
#
# Fails CI (exit 1) on any violation.

set -euo pipefail

echo "→ Hard Rule 4 — no raw RNG outside scripts/core/rng.gd"

RNG_SERVICE="engines/godot/scripts/core/rng.gd"

# Match bare function names or RandomNumberGenerator.new() — the post-filter
# step then strips method calls (e.g. `rng.randi()`) which are the correct
# pattern.
MATCH='(randf_range|randfn|randi|randf)[[:space:]]*\(|RandomNumberGenerator\.new[[:space:]]*\('
# Post-filter drops lines that are either pure comments OR method calls on
# one of the RNG function names (method call = preceded by a dot).
STRIP_COMMENTS='^[0-9]+:[[:space:]]*#'
STRIP_METHOD_CALLS='\.(randi|randf|randf_range|randfn)[[:space:]]*\('

if [[ ! -d "engines/godot" ]]; then
    echo "  (no engines/godot/ directory — skipping)"
    exit 0
fi

violations=0
while IFS= read -r file; do
    if [[ "$file" == "$RNG_SERVICE" ]]; then
        continue
    fi
    matches=$(grep -nE "$MATCH" "$file" 2>/dev/null \
        | grep -vE "$STRIP_COMMENTS" \
        | grep -vE "$STRIP_METHOD_CALLS" \
        || true)
    if [[ -n "$matches" ]]; then
        echo ""
        echo "::error file=$file::Hard Rule 4 violation"
        echo "$matches" | sed 's/^/    /'
        violations=$((violations + 1))
    fi
done < <(find engines/godot -path engines/godot/addons -prune -o -name '*.gd' -type f -print)  # vendored addons are third-party, never shipped in a release build

if [[ $violations -gt 0 ]]; then
    echo ""
    echo "::error::Hard Rule 4 violations in $violations file(s)."
    echo "::error::All randomness must route through Rng.stream(name) — see $RNG_SERVICE."
    exit 1
fi

echo "✓ Hard Rule 4 compliant — no raw RNG outside $RNG_SERVICE"
