#!/usr/bin/env bash
# tools/ios-deploy.sh — Build + install + launch Omens v2 on your paired iPhone.
#
# Chain:
#   1. Godot iOS export        → engines/godot/exports/ios/build/omens.xcodeproj
#   2. xcodebuild (Debug)      → .app bundle under DerivedData
#   3. xcrun devicectl install → push .app to the iPhone
#   4. xcrun devicectl launch  → start the app
#
# v2 has no custom Swift bridge, no SIWA/StoreKit, no custom entitlements —
# so v1's fix-ios-export.py patcher is NOT needed here. If/when we add native
# iOS code (SIWA, IAP, etc.), lift the patcher pattern from
# olympus-616/omens/scripts/fix-ios-export.py.
#
# Usage:
#   bash tools/ios-deploy.sh                  # full chain
#   bash tools/ios-deploy.sh --no-launch      # install, don't launch
#   bash tools/ios-deploy.sh --no-install     # build only, don't push
#   bash tools/ios-deploy.sh --skip-export    # reuse current xcodeproj
#   bash tools/ios-deploy.sh --skip-build     # reuse current .app
#   bash tools/ios-deploy.sh --release        # Release config instead of Debug

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

GODOT_BIN="${GODOT_BIN:-/Applications/Godot.app/Contents/MacOS/Godot}"
GODOT_PRESET="iOS"
EXPORT_DIR="engines/godot/exports/ios/build"
XCODEPROJ="$REPO_ROOT/$EXPORT_DIR/omens.xcodeproj"
BUNDLE_ID="com.guardians-of-olympus.omens"
CONFIG="Debug"
EXPORT_FLAG="--export-debug"
BUILD_LOG="/tmp/omens-ios-build.log"
GODOT_EXPORT_LOG="/tmp/omens-ios-godot-export.log"

DO_EXPORT=1
DO_BUILD=1
DO_INSTALL=1
DO_LAUNCH=1

while [[ $# -gt 0 ]]; do
    case "$1" in
        --no-launch)   DO_LAUNCH=0; shift;;
        --no-install)  DO_INSTALL=0; DO_LAUNCH=0; shift;;
        --skip-export) DO_EXPORT=0; shift;;
        --skip-build)  DO_BUILD=0; shift;;
        --release)     CONFIG="Release"; EXPORT_FLAG="--export-release"; shift;;
        -h|--help)
            sed -n '2,/^$/p' "$0" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *)             echo "Unknown arg: $1" >&2; exit 2;;
    esac
done

step() { printf "\n\033[1;36m▶ %s\033[0m\n" "$*"; }
ok()   { printf "  \033[32m✓ %s\033[0m\n" "$*"; }
warn() { printf "  \033[33m⚠ %s\033[0m\n" "$*"; }
die()  { printf "  \033[31m✗ %s\033[0m\n" "$*" >&2; exit 1; }

# ─── Pre-flight ───────────────────────────────────────────────────────────────

step "Pre-flight"
[[ -x "$GODOT_BIN" ]] || die "Godot not found at $GODOT_BIN (set GODOT_BIN env to override)"
command -v xcodebuild >/dev/null || die "xcodebuild not on PATH — install Xcode command-line tools"
command -v xcrun >/dev/null || die "xcrun not on PATH"
ok "toolchain present ($("$GODOT_BIN" --version 2>&1 | head -1))"

if [[ $DO_EXPORT -eq 1 ]]; then
    if pgrep -f "Godot.app/Contents/MacOS/Godot" >/dev/null 2>&1; then
        warn "Godot editor is running — CLI export may conflict with editor-held .godot cache"
    fi
fi

# ─── Device detection ─────────────────────────────────────────────────────────

if [[ $DO_INSTALL -eq 1 ]]; then
    step "Detect paired iPhone"
    DEVICE=$(xcrun devicectl list devices 2>/dev/null \
        | grep -iE 'iPhone|iPad' \
        | grep -oE '[A-F0-9]{8}-[A-F0-9]{4}-[A-F0-9]{4}-[A-F0-9]{4}-[A-F0-9]{12}' \
        | head -1 || true)
    if [[ -z "$DEVICE" ]]; then
        die "No paired iPhone/iPad found via 'xcrun devicectl list devices'"
    fi
    ok "device: $DEVICE"
fi

# ─── Build info (so the installed app reports the right sha + context) ────────

step "Write build info"
CONTEXT="ios" bash tools/write-build-info.sh >/dev/null
ok "build info written"

# ─── 1. Godot iOS export ──────────────────────────────────────────────────────

if [[ $DO_EXPORT -eq 1 ]]; then
    step "Godot iOS export (preset: $GODOT_PRESET → $EXPORT_DIR)"
    mkdir -p "$EXPORT_DIR"
    if ! "$GODOT_BIN" --headless --path engines/godot \
            $EXPORT_FLAG "$GODOT_PRESET" "$XCODEPROJ" \
            >"$GODOT_EXPORT_LOG" 2>&1; then
        tail -30 "$GODOT_EXPORT_LOG" >&2
        die "Godot export failed — see $GODOT_EXPORT_LOG"
    fi
    if [[ ! -d "$XCODEPROJ" ]]; then
        tail -30 "$GODOT_EXPORT_LOG" >&2
        die "Godot export did not produce $XCODEPROJ"
    fi
    ok "xcodeproj at $XCODEPROJ"
else
    warn "skipping Godot export (--skip-export)"
fi

# ─── 2. xcodebuild ────────────────────────────────────────────────────────────

if [[ $DO_BUILD -eq 1 ]]; then
    step "xcodebuild ($CONFIG / iphoneos)"
    # -allowProvisioningUpdates lets Xcode auto-fetch/regenerate profiles.
    if ! xcodebuild \
            -project "$XCODEPROJ" \
            -scheme omens \
            -configuration "$CONFIG" \
            -destination 'generic/platform=iOS' \
            -allowProvisioningUpdates \
            build \
            >"$BUILD_LOG" 2>&1; then
        tail -50 "$BUILD_LOG" >&2
        die "xcodebuild failed — full log at $BUILD_LOG"
    fi
    APP_PATH=$(find ~/Library/Developer/Xcode/DerivedData -type d -path "*${CONFIG}-iphoneos/omens.app" -mmin -10 2>/dev/null | head -1)
    [[ -n "$APP_PATH" && -d "$APP_PATH" ]] || die "Could not locate built omens.app — see $BUILD_LOG"
    ok "built: $APP_PATH"
else
    warn "skipping xcodebuild (--skip-build)"
    APP_PATH=$(find ~/Library/Developer/Xcode/DerivedData -type d -path "*${CONFIG}-iphoneos/omens.app" 2>/dev/null | head -1)
    [[ -n "$APP_PATH" ]] || die "No previous omens.app found — can't --skip-build cold"
fi

# ─── 3. Install on device ─────────────────────────────────────────────────────

if [[ $DO_INSTALL -eq 1 ]]; then
    step "Install on $DEVICE"
    xcrun devicectl device install app --device "$DEVICE" "$APP_PATH" 2>&1 \
        | grep -E 'Installed|installationURL|Error|error' >&2 || true
    ok "installed"
fi

# ─── 4. Launch ────────────────────────────────────────────────────────────────

if [[ $DO_LAUNCH -eq 1 ]]; then
    step "Launch $BUNDLE_ID on $DEVICE"
    xcrun devicectl device process launch --device "$DEVICE" "$BUNDLE_ID" 2>&1 \
        | grep -E 'Launched|processIdentifier|Error|error' >&2 || true
    ok "launched"
fi

printf "\n\033[1;32m✓ iOS deploy complete\033[0m\n"
