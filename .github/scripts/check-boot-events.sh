#!/bin/bash
# check-boot-events.sh — Validate the Omens boot log matches expected events.
#
# EOS-1 as CI. Reads stdout from stdin (or $1 path), asserts every required
# event is present AND no unexpected ERROR / status=FAIL lines appear.
#
# Required events grow as the kernel grows. Keep the list small enough that
# normal iteration doesn't thrash it, strict enough that regressions bite.

set -euo pipefail

if [[ $# -eq 1 ]]; then
    output=$(cat "$1")
else
    output=$(cat)
fi

REQUIRED_EVENTS=(
    "omens.log.service.ready"
    "omens.rng.service.ready"
    "omens.registry.ready"
    "omens.overlay.ready"
    "omens.splash.ready"
    "omens.splash.self_test.result status=PASS"
)

echo "→ Boot event check — ${#REQUIRED_EVENTS[@]} required events, zero ERROR lines allowed"

missing=()
for event in "${REQUIRED_EVENTS[@]}"; do
    if ! echo "$output" | grep -qF "$event"; then
        missing+=("$event")
    fi
done

if [[ ${#missing[@]} -gt 0 ]]; then
    echo ""
    echo "::error::Missing expected boot events (${#missing[@]}):"
    for e in "${missing[@]}"; do
        echo "    - $e"
    done
    exit 1
fi

errors=$(echo "$output" | grep -E 'SCRIPT ERROR|ERROR: |status=FAIL' || true)
if [[ -n "$errors" ]]; then
    echo ""
    echo "::error::Boot output contains error lines:"
    echo "$errors" | sed 's/^/    /'
    exit 1
fi

echo "✓ Boot smoke passed — all ${#REQUIRED_EVENTS[@]} events present, no errors"
