# `engines/godot/` — Omens v2 Godot project

The Godot engine instance of Omens. Per ADR-002 (v2 edition), Omens v2 runs on the **stock (non-Mono) Godot engine, current stable branch** (4.7.x at this writing).

Per ADR-005, the shell + bundled modes are written in **GDScript**. No .NET, no NuGet, no `omens.csproj`.

---

## Install

```bash
brew install --cask godot
```

This installs `/Applications/Godot.app` — the stock build. **Do not use `Godot_mono.app`** for this project; it will re-add a `[dotnet]` section to `project.godot` on every open, churning the file against the ADR-002 decision. If you already have `Godot_mono.app` installed for another project (e.g., v1 Omens at `olympus-616/omens`), that's fine — just do not open the v2 project with it.

Verify:

```bash
/Applications/Godot.app/Contents/MacOS/Godot --version
# expect: 4.7.x.stable.official.<hash>
```

## Open the project

```bash
open -a "/Applications/Godot.app" /path/to/omens/engines/godot/project.godot
```

Or set `project.godot` to open with Godot by default and double-click.

## Run the project

- **In the editor:** F5 (or the ▶ play button). The splash scene (`scenes/splash.tscn`) runs as the main scene: dark-navy background, centered gilt "Omens" title.
- **Headless from CLI:** `cd engines/godot && godot --path . --headless` (useful for CI).

## `.uid` files — commit them

Godot 4 generates a stable UID for every script and resource on first import, written to a `.uid` file alongside the source (e.g., `scripts/splash.gd` → `scripts/splash.gd.uid`, content: `uid://<base32>`). The UID is how scenes and other resources reference the script internally — if it isn't in git, a fresh clone regenerates a different UID and any scene referencing the script by UID silently breaks.

**Commit every `.uid` file alongside its source.** Watch for them in `git status` after adding a new script, scene, or resource — Godot produces the `.uid` on the next editor import or headless run, which may be after the initial commit.

---

## Watch the logs during development — mandatory

**This is the EOS-1 principle**: *the AI sees its own logs of the system it is building.* A feature is **not validated** unless its log output has been read.

Godot writes per-session logs to:

```
~/Library/Application Support/Godot/app_userdata/Omens/logs/
```

File layout:

| File | What |
|---|---|
| `godot.log` | **Always the current session.** Overwritten on each launch. |
| `godot<timestamp>.log` | Rotated historical sessions (preserved for post-mortem). |
| `session_*.jsonl` | Structured diagnostic events emitted by the shell's `Log` service (lands with Stage 1 scaffolding). |

### Tail during development

```bash
tail -f ~/Library/Application\ Support/Godot/app_userdata/Omens/logs/godot.log
```

A clean editor launch looks like:

```
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
OpenGL API 4.1 Metal - 90.5 - Compatibility - Using Device: Apple - Apple M3 Max
```

Anything beyond those two lines is signal — warnings, errors, `print()` from GDScript, debug-adapter / LSP binding failures, import failures, script compile errors.

### For AI agents working on this project

**Every time you launch Godot during development, also tail the log in a background job and read it.** If you edit a scene or script and don't watch the log afterward, you have not validated the change — you've merely written code and hoped.

Pattern:

```bash
# launch editor
open -a "/Applications/Godot.app" /path/to/omens/engines/godot/project.godot

# in parallel, keep eyes on the log
tail -f ~/Library/Application\ Support/Godot/app_userdata/Omens/logs/godot.log
```

Or, after a specific interaction (F5 run, scene edit, script change):

```bash
# dump the current session log
cat ~/Library/Application\ Support/Godot/app_userdata/Omens/logs/godot.log
```

### Platform-specific log paths (for future reference)

Current setup covers macOS desktop. When Omens ships to additional platforms, logs come from different sources — each must be routed into the AI's visibility before that platform is considered iterable:

| Platform | Log location | Status |
|---|---|---|
| **macOS editor** | `~/Library/Application Support/Godot/app_userdata/Omens/logs/godot.log` | **✅ wired now** |
| **Windows editor** | `%APPDATA%\Godot\app_userdata\Omens\logs\godot.log` (Git Bash: `"$APPDATA/Godot/app_userdata/Omens/logs/godot.log"`) | ⏳ path documented; not yet observed on disk |
| **iOS device** | `tools/pull-iphone-logs.sh` equivalent (not yet in v2; lift from v1 when iOS iteration opens) | ⏳ pending |
| **Android device** | `adb logcat` filtered to Godot tag; wrapper script TBD | ⏳ pending |
| **Web (browser)** | Browser DevTools console; headless Chrome → stdout wrapper TBD | ⏳ pending |
| **Offgrid appliance** | Godot stdout → systemd journal; `journalctl` pull TBD | ⏳ pending |

Each platform expansion ships with its log-visibility wrapper. The principle does not bend.

---

## iOS export (future — not yet wired in v2)

v1 had `scripts/fix-ios-export.py` as a mandatory patcher (Godot regenerates `project.pbxproj` + `omens.entitlements` from scratch on every iOS export; the patcher re-applies Swift bridge, framework links, entitlements, and deployment-target bumps).

v2 lifts and adapts that patcher **when iOS iteration first becomes needed** — not before. For now, iOS is a stated target but not an active iteration surface.

When iOS work opens:
1. Lift `scripts/fix-ios-export.py` from v1 (`olympus-616/omens/scripts/fix-ios-export.py`).
2. Adapt for v2's bundle id (TBD), SIWA state (ADR-010), StoreKit integration (ADR-010).
3. Lift `tools/pull-iphone-logs.sh` from v1 so the EOS-1 principle extends to iOS.
4. Document the full `ios-deploy.sh` chain in `engines/godot/exports/ios/README.md` (parallel to the v1 doc).

---

## References

- **ADR-002 (v2 edition)** — Godot engine pin: 4.7.x stock, not Mono.
- **ADR-005** — shell scripting language → GDScript.
- **Constitution Article 6** — The Shell Kernel.
- **Constitution Article 20 §20.1** — Hard Rules 1–4 (now resolved to GDScript idioms via ADR-005).

---

*Λόγος ↻ Λόγος*

`Γένοιτο.`
