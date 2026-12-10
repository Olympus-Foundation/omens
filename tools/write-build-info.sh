#!/bin/bash
# write-build-info.sh — Generate engines/godot/build_info.json for the BuildInfo autoload.
#
# Prefers environment variables from the current build context, falling back
# to git if run locally:
#
#   Netlify:        COMMIT_REF, BRANCH, CONTEXT, REVIEW_ID
#   GitHub Actions: GITHUB_SHA, GITHUB_REF_NAME, GITHUB_RUN_ID
#   Local:          git rev-parse / git branch --show-current
#
# The output file is gitignored (see .gitignore) and regenerated on every build.
# Called by tools/export-web.sh immediately before the Godot pre-import.

set -euo pipefail

OUT="engines/godot/build_info.json"

# --- SHA
if [[ -n "${COMMIT_REF:-}" ]]; then
    SHA="$COMMIT_REF"
elif [[ -n "${GITHUB_SHA:-}" ]]; then
    SHA="$GITHUB_SHA"
else
    SHA="$(git rev-parse HEAD 2>/dev/null || echo 'unknown')"
fi

# --- Branch
if [[ -n "${BRANCH:-}" ]]; then
    BRANCH_NAME="$BRANCH"
elif [[ -n "${GITHUB_REF_NAME:-}" ]]; then
    BRANCH_NAME="$GITHUB_REF_NAME"
else
    BRANCH_NAME="$(git branch --show-current 2>/dev/null || echo 'unknown')"
fi

# --- Context
if [[ -n "${CONTEXT:-}" ]]; then
    CTX="$CONTEXT"
    if [[ -n "${REVIEW_ID:-}" && "$CTX" == "deploy-preview" ]]; then
        CTX="$CTX #$REVIEW_ID"
    fi
elif [[ -n "${GITHUB_RUN_ID:-}" ]]; then
    CTX="ci"
elif [[ "${1:-}" != "" ]]; then
    CTX="$1"
else
    CTX="local"
fi

BUILT_AT="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

cat > "$OUT" <<EOF
{
  "sha": "$SHA",
  "branch": "$BRANCH_NAME",
  "context": "$CTX",
  "built_at": "$BUILT_AT"
}
EOF

echo "→ Wrote $OUT:"
cat "$OUT"
