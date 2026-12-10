#!/bin/bash
# tools/sync-trust.sh — Carry the trust material into the Godot project (ADR-015).
#
# Run from anywhere. The committed, engine-neutral copy lives at the repo root
# in trust/; Godot can only load from inside engines/godot/, so this copies it
# to engines/godot/trust/ (generated, ignored by git).
#
#   trust/cosmos-logos.root.pem      the root public key (committed)
#   trust/cosmos-logos.schema.json   the cosmos-logos schema, pinned to a grid commit
#   trust/cosmos-logos.signed.json   the newest signed envelope known at commit time (the floor)
#
# R-109: if TRUST_ENVELOPE_URL is set, the newest envelope at that public address
# is fetched and shipped instead, but only if its signature verifies under the
# committed root key and its serial is higher than the committed copy's. It
# never ships a lower serial. It says which copy it shipped.
#
# Anything missing is reported and left out: the build then fails closed at run
# time (IdentityNodes verifies nothing without a root).

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$REPO_ROOT/trust"
DST="$REPO_ROOT/engines/godot/trust"
mkdir -p "$DST"
PY="$(command -v python3 || command -v python || true)"

for f in cosmos-logos.root.pem cosmos-logos.schema.json cosmos-logos.signed.json; do
    if [[ -f "$SRC/$f" ]]; then
        cp "$SRC/$f" "$DST/$f"
        echo "→ trust: $f copied"
    else
        echo "→ trust: $f absent in trust/ (the build fails closed without it)"
    fi
done

# Prints the serial of an envelope verified under the root key, or nothing.
verified_serial() {
    local envelope="$1" root="$2" work
    work="$(mktemp -d)"
    [[ -n "$PY" ]] || { rm -rf "$work"; return 0; }
    if "$PY" - "$envelope" "$work" <<'PY'
import base64, json, sys
env = json.load(open(sys.argv[1], encoding="utf-8"))
open(sys.argv[2] + "/payload", "wb").write(base64.b64decode(env["payload"]))
open(sys.argv[2] + "/sig", "wb").write(base64.b64decode(env["signature"]))
PY
    then
        if openssl dgst -sha256 -verify "$root" -signature "$work/sig" "$work/payload" >/dev/null 2>&1; then
            "$PY" -c 'import json,sys; s=json.load(open(sys.argv[1],encoding="utf-8"))["metadata"]["serial"]; print(int(s)) if float(s)==int(s) else None' "$work/payload"
        fi
    fi
    rm -rf "$work"
}

ROOT="$SRC/cosmos-logos.root.pem"
if [[ -n "${TRUST_ENVELOPE_URL:-}" && -f "$ROOT" ]]; then
    committed=0
    if [[ -f "$SRC/cosmos-logos.signed.json" ]]; then
        committed="$(verified_serial "$SRC/cosmos-logos.signed.json" "$ROOT")"
        committed="${committed:-0}"
    fi
    fetched="$(mktemp)"
    if curl -fsS --max-time 10 --proto '=https' -o "$fetched" "$TRUST_ENVELOPE_URL"; then
        serial="$(verified_serial "$fetched" "$ROOT")"
        if [[ -n "$serial" && "$serial" -gt "$committed" ]]; then
            cp "$fetched" "$DST/cosmos-logos.signed.json"
            echo "→ trust: shipped the fetched envelope, serial $serial (committed copy: serial $committed)"
        elif [[ -n "$serial" ]]; then
            echo "→ trust: fetched envelope verifies at serial $serial, not above the committed $committed; shipped the committed copy"
        else
            echo "→ trust: fetched envelope does not verify under the committed root key; shipped the committed copy"
        fi
    else
        echo "→ trust: could not fetch TRUST_ENVELOPE_URL; shipped the committed copy"
    fi
    rm -f "$fetched"
elif [[ -n "${TRUST_ENVELOPE_URL:-}" ]]; then
    echo "→ trust: TRUST_ENVELOPE_URL set but no root key in trust/; nothing fetched"
fi
