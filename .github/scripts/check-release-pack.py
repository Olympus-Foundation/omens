#!/usr/bin/env python3
"""Fail if a release pack carries anything only a developer build may carry.

ADR-015 §6 and AC-1.8: a release build contains no preview code and no test
root. This reads the file directory of a Godot 4 .pck (pack formats 3 and 4,
directory not encrypted) and fails on any path under a developer-only folder.
It reads the directory, not the bytes, so a path written inside a script and a
compressed script both read correctly.

Usage: python3 .github/scripts/check-release-pack.py public/index.pck
"""
import struct
import sys

FORBIDDEN = ("dev_only/", "tests/", "addons/gdUnit4/", "reports/")
PACK_DIR_ENCRYPTED = 1


def list_pack(path):
    data = open(path, "rb").read()
    if data[:4] != b"GDPC":
        raise SystemExit(f"::error::{path} is not a Godot pack (no GDPC magic)")
    fmt, _major, _minor, _patch, flags = struct.unpack_from("<5I", data, 4)
    if fmt < 3:
        raise SystemExit(f"::error::pack format {fmt} is not supported; expected 3 or later")
    if flags & PACK_DIR_ENCRYPTED:
        raise SystemExit("::error::the pack directory is encrypted; this check cannot read it")
    pos = struct.unpack_from("<Q", data, 32)[0]
    count = struct.unpack_from("<I", data, pos)[0]
    pos += 4
    paths = []
    for _ in range(count):
        length = struct.unpack_from("<I", data, pos)[0]
        pos += 4
        paths.append(data[pos:pos + length].rstrip(b"\0").decode("utf-8"))
        pos += length + 8 + 8 + 16 + 4  # offset, size, md5, flags
    return paths


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    paths = list_pack(sys.argv[1])
    bad = [p for p in paths if p.startswith(FORBIDDEN)]
    print(f"→ Release pack {sys.argv[1]}: {len(paths)} files")
    if bad:
        for p in bad:
            print(f"::error::developer-only file in a release pack: {p}")
        sys.exit(1)
    print(f"✓ No developer-only files ({', '.join(FORBIDDEN)})")


if __name__ == "__main__":
    main()
