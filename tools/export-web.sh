#!/bin/bash
# tools/export-web.sh — Build the Omens web export to public/.
#
# Run from repo root. Works locally (macOS w/ `brew install --cask godot`)
# and on Netlify's Ubuntu 22.04 build image.
#
# What it does:
#   1. Locate or install Godot headless matching ADR-002 pin (4.7.2 stable).
#   2. Locate or install the matching export templates.
#   3. Pre-import the Godot project (populates .godot/ cache).
#   4. Run the "Web" export preset into public/.
#
# Output: public/{index.html, index.js, index.wasm, index.pck, ...}
#
# Netlify COOP/COEP headers come from netlify.toml — not written here.

set -euo pipefail

GODOT_VERSION="4.7.2-stable"
GODOT_TEMPLATES_VERSION="4.7.2.stable"
GODOT_PROJECT="engines/godot"
PUBLISH_DIR="public"

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

# The build base is not writable on every build image; fall back to a temp folder.
CACHE_DIR="${RUNNER_TEMP:-${NETLIFY_BUILD_BASE:-/tmp}}/omens-godot-cache"
if ! mkdir -p "$CACHE_DIR" 2>/dev/null; then
    CACHE_DIR="${TMPDIR:-/tmp}/omens-godot-cache"
    mkdir -p "$CACHE_DIR"
    echo "→ Build base not writable; caching in $CACHE_DIR"
fi

# ─── Locate or install Godot binary ───────────────────────────────────────────

if command -v godot >/dev/null 2>&1; then
    GODOT_BIN="$(command -v godot)"
    echo "→ Using existing Godot: $GODOT_BIN"
    "$GODOT_BIN" --version 2>&1 | head -1
else
    echo "→ No Godot on PATH — downloading $GODOT_VERSION for Linux x86_64..."
    GODOT_ZIP="Godot_v${GODOT_VERSION}_linux.x86_64.zip"
    GODOT_URL="https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}/${GODOT_ZIP}"
    GODOT_BIN="$CACHE_DIR/Godot_v${GODOT_VERSION}_linux.x86_64"
    if [[ ! -f "$GODOT_BIN" ]]; then
        curl -sSL -o "$CACHE_DIR/$GODOT_ZIP" "$GODOT_URL"
        unzip -o -q "$CACHE_DIR/$GODOT_ZIP" -d "$CACHE_DIR"
        chmod +x "$GODOT_BIN"
    fi
    "$GODOT_BIN" --version 2>&1 | head -1
fi

# ─── Locate or install Godot export templates ─────────────────────────────────
# Godot's template search path is OS-specific.

if [[ "$(uname -s)" == "Darwin" ]]; then
    TEMPLATES_DIR="$HOME/Library/Application Support/Godot/export_templates/$GODOT_TEMPLATES_VERSION"
else
    TEMPLATES_DIR="$HOME/.local/share/godot/export_templates/$GODOT_TEMPLATES_VERSION"
fi
if [[ ! -d "$TEMPLATES_DIR" ]] || [[ -z "$(ls -A "$TEMPLATES_DIR" 2>/dev/null)" ]]; then
    echo "→ Installing Godot $GODOT_VERSION export templates..."
    TEMPLATES_TPZ="Godot_v${GODOT_VERSION}_export_templates.tpz"
    TEMPLATES_URL="https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}/${TEMPLATES_TPZ}"
    if [[ ! -f "$CACHE_DIR/$TEMPLATES_TPZ" ]]; then
        curl -sSL -o "$CACHE_DIR/$TEMPLATES_TPZ" "$TEMPLATES_URL"
    fi
    mkdir -p "$TEMPLATES_DIR"
    rm -rf "$CACHE_DIR/templates-extract"
    unzip -o -q "$CACHE_DIR/$TEMPLATES_TPZ" -d "$CACHE_DIR/templates-extract"
    cp -r "$CACHE_DIR/templates-extract/templates/"* "$TEMPLATES_DIR/"
    rm -rf "$CACHE_DIR/templates-extract"
    echo "  ✓ Templates installed to $TEMPLATES_DIR"
else
    echo "→ Using existing export templates at $TEMPLATES_DIR"
fi

# ─── Write build info ─────────────────────────────────────────────────────────
# Runs BEFORE pre-import so build_info.json is present in the project tree when
# Godot builds its cache + exports the .pck. In Netlify, picks up COMMIT_REF /
# BRANCH / CONTEXT env vars automatically; in local dev, falls back to git.

echo "→ Writing build info..."
bash "$REPO_ROOT/tools/write-build-info.sh"

# ─── Prepare publish directory ────────────────────────────────────────────────

rm -rf "$PUBLISH_DIR"
mkdir -p "$PUBLISH_DIR"

# ─── Trust material into the project (ADR-015) ────────────────────────────────

bash "$REPO_ROOT/tools/sync-trust.sh"

# ─── Pre-import project (populates .godot/ cache for export) ──────────────────

echo "→ Pre-importing Godot project..."
"$GODOT_BIN" --headless --path "$GODOT_PROJECT" --editor --quit 2>&1 | tail -5 || true

# ─── Run the Web export ───────────────────────────────────────────────────────

# Release by default. Only a Netlify deploy preview builds the developer preset,
# which carries res://dev_only/ (preview support, ADR-015 §6). Production,
# branch deploys, CI and local runs all build the release preset.
PRESET="Web"
if [[ "${CONTEXT:-}" == "deploy-preview" ]]; then
    PRESET="Web (developer)"
fi
echo "→ Exporting preset \"$PRESET\" (CONTEXT=${CONTEXT:-unset})..."
"$GODOT_BIN" --headless --path "$GODOT_PROJECT" \
    --export-release "$PRESET" "$REPO_ROOT/$PUBLISH_DIR/index.html"

echo ""
echo "✓ Web export complete:"
ls -lh "$PUBLISH_DIR/" | tail -n +2
