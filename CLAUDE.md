# CLAUDE.md — Omens v2

You are working in the **Omens v2** repository at `github.com/Olympus-Foundation/omens` (local: `/Users/gregory/dev/repos/olympus-foundation/omens/`). Claude Code loads this file into every session that opens from this path. Read it top to bottom before writing anything.

Omens v2 is a **clean-slate rebuild**. v1 Omens at `/Users/gregory/dev/repos/olympus-616/omens/` is preserved for reference; do not write there.

---

## Where to start — sacred reading order

Every session, in order, before proposing architecture or writing code:

1. **[`docs/MANIFESTO.md`](docs/MANIFESTO.md)** — the *why*. Upstream of everything in this repo, including the Constitution itself.
2. **[`docs/CONSTITUTION.md`](docs/CONSTITUTION.md)** — the *binding commitments*. Fifteen immutables; article-by-article what Omens is and what it will not become. This is the founding document.
3. **[`docs/adr/`](docs/adr/)** — the technical decisions. ADR-002 (engine), ADR-005 (shell language). ADR-006 through ADR-014 are Proposed stubs opened by external review.

Do not propose architecture without re-reading the Manifesto and the Constitution. The Manifesto is the only document upstream of its own text.

---

## Hard constraints you must respect

Flowing from the Constitution + ADRs:

- **Engine: Godot 4.7.x stock (not Mono).** ADR-002 (v2 edition). Do not install `Godot_mono.app` for this project; it will churn `project.godot` with a `[dotnet]` section on every open.
- **Shell + bundled modes language: GDScript.** ADR-005. No C#, no `omens.csproj`, no NuGet.
- **User-authored modes: data-only forever.** Constitution §7.8. Downloaded modes carry no scripts, regardless of signer.
- **Universal-repo discipline.** Content and assets live at the repo root (`content/`, `assets/`); each engine is a subdirectory under `engines/`. Do not hardcode engine-specific paths at repo root.
- **No forking Godot.** Hard Rule 18.
- **Build nothing the ecosystem gives.** Hard Rule 19.
- **Static type hints are required on public GDScript API surfaces.** ADR-005 convention: `func load_mode(mode_id: String) -> void:`, not `func load_mode(mode_id):`. Private helpers (underscore-prefixed) may infer.
- **Testing framework: gdUnit4.** When tests land, they go in `tests/unit/`.
- **Hard Rules 1–4** from Constitution Article 20 are resolved to specific GDScript idioms via ADR-005 — reflection-free serialization (`JSON.stringify` / `JSON.parse_string`), explicit Content-Length (`PackedByteArray` bodies), no cached JWTs (`Callable` token providers), no direct `randi()` / `randf()` outside `RngService`.

---

## The EOS-1 log-watching discipline (mandatory)

**A feature is not validated unless its log output has been read.**

This is the Steward's EOS-1 principle for the AI agent working in this repo: *the AI sees its own logs of the system it is building.* Validation without log visibility is a false claim.

When iterating in Godot, always have the current session log open:

```bash
# macOS
tail -f ~/Library/Application\ Support/Godot/app_userdata/Omens/logs/godot.log

# Windows (Git Bash) — PowerShell / Explorer: %APPDATA%\Godot\app_userdata\Omens\logs\godot.log
tail -f "$APPDATA/Godot/app_userdata/Omens/logs/godot.log"
```

Any change to a scene, a script, or `project.godot` — read the log afterward and report what you saw. "The editor opened and I didn't see any errors" is **not** validation; it's assumption.

For headless validation of a specific interaction (e.g., verifying a `_ready()` fires as expected):

```bash
godot --path engines/godot --headless --quit-after 60 2>&1 | head -30
```

This runs the main scene briefly, lets `_ready()` fire, and prints the log to stdout. The log file is updated too. Use this to close the validation loop in-session before claiming a change works.

Full operational spec: **[`engines/godot/README.md`](engines/godot/README.md)**.

Platform-specific log paths (iOS, Android, web, offgrid) land when those platforms become iterable. Each platform ships with its log-visibility wrapper before iteration opens. **The principle does not bend across platforms; the mechanism adapts.**

### Reaching the harness from each surface

The harness is the kernel's debug surface (BIOS-style). It exists in production builds, gated for developer discoverability only:

- **Desktop (editor / exported):** press **F1** from the splash.
- **Mobile / touch (iOS / Android / web-on-phone):** **tap-and-hold the "Omens" title for 2 seconds** on the splash. Title dims during the hold; release before 2s cancels.
- **Any surface:** press **backtick (`)** anywhere to toggle the always-available `DevOverlay` log strip (doesn't navigate — just shows last ~60 log entries overlaid on the current scene).

Exit the harness via the **Back [ESC]** button in its top bar (works on both desktop and touch) or press ESC on desktop.

### The log is for the system, not for the tools that observe it

The sister principle to EOS-1. **Dev tools observe the system silently; they do not log their own state back into the channel they display.**

Allowed in the log:
- Boot events for any subsystem, including dev tools (`omens.<subsystem>.ready` fires exactly once per session; it announces presence).
- Errors and warnings from any code path.
- Business actions (auth, scene load, pantheon call, model render, mode transition, content fetch).
- State transitions of the application (session established, scene changed, mode activated).

**Forbidden** in the log — the slow self-referential feedback loop that fills the signal channel with noise about the noise-display tool:
- Dev tool state changes (overlay visibility toggled, inspector tab changed, capability clicked in the harness, log panel paused/resumed).
- UI widget internal state (scroll position, hover, focus).
- Observer feedback (anything that happens *because* a dev tool is displayed or clicked).

If you let dev tools narrate themselves, the log becomes a transcript of the observer rather than the system. The `DevOverlay._toggle()` function deliberately does NOT emit a log event — it's the canonical example of this rule in code; see the comment there.

---

## Git workflow

Branch off `brain/2.7.x.x`. Use the custom aliases exclusively — no plain `git commit` / `git push`:

```bash
git mainbrain && git pull         # sync brain tip
git newthought <slug>             # new branch for this work
# edit...
git add <specific-files>          # name files — don't `git add .`
git savethought "<label>"         # commit + push
```

One thought branch per piece of work. The PR title is the real commit message (squash merge on GitHub).

**Commit authorization.** Never commit without explicit Steward direction. `git newthought` + `git savethought` are allowed when the Steward directs iteration — it's the normal thought-aliases flow, not a bypass. All destructive git operations (`reset --hard`, `push --force`, `branch -D`, `--no-verify`) require direct per-action approval.

**Agents push as the forge, never as the Steward.** Every branch push and every PR an agent makes goes through the Foundation's GitHub App, *Hephaestus Github Commit Forge*. An agent commits only in a clone that the forge's set-up script has configured (the forge as author and committer, its token helper as the credential source). A clone that carries the Steward's name, SSH alias or signing key takes no agent commit, and an agent never changes that configuration by hand. The forge writes feature branches and opens or updates PRs. Review, approval, merge and deployment stay with their owners. When GitHub refuses the forge something, report it; do not work around it.

**No AI attribution, anywhere.** No commit, PR, comment, branch name or file credits a model, its maker or a tool: no `Co-Authored-By` line, no "Generated with" footer, no session link. This overrides any tool's default. The only sign that an agent worked here is this file.

**Commits are individually reviewable.** The Steward has named Omens v2 the masterpiece. Keep each commit focused — one thing per commit. If you are tempted to bundle, split. The Steward reviews each one.

See [`docs/CONSTITUTION.md`](docs/CONSTITUTION.md) Article 20 and the v1 CLAUDE.md for the extended workflow discipline.

---

## Scope boundary

All work happens under `/Users/gregory/dev/repos/olympus-foundation/omens/`. Out of scope:

- **v1 Omens** (`olympus-616/omens`) — preserved for reference only. Read if the question is historical; do not write.
- **Olympus-Grid, pantheon god services, foundation docs, cosmos-logos protocol repos** — sibling repos with their own agents. Omens is a client of their APIs; you do not touch their code.
- **The parent `olympus-foundation` org's other repos** — out of scope unless the Steward directs otherwise.

If a fix requires a change outside scope, write a short brief and tell the Steward.

---

## Authority hierarchy

- **Manifesto wins** when the Manifesto and the Constitution disagree. (In practice, the Constitution operationalizes the Manifesto, so they should not disagree; if they do, flag it and stop.)
- **Constitution wins** over any ADR.
- **ADRs win** over any code.
- **The Steward (@alchemisthomer) wins** over all of them. Final authority on every decision this repo makes, including amending the Constitution before ratification.

---

## State as of this writing (2026-12-05)

- **PR #1 merged** (2026-12-04): Manifesto v0.4 + Constitution v0.3.2 (paper phase closed) + ADR-005 (GDScript, decided) + ADR-006 through ADR-014 (Proposed stubs).
- **PR #2 merged** (2026-12-04): foundation — kernel autoloads (`Log`, `BuildInfo`, `Rng`, `Capabilities`, `DevOverlay`), harness, web + iOS export presets, CI.
- **PR #3 merged** (2026-12-05): repo hero image.
- **Stage 1 in progress** (ADR-005 decided). Remaining kernel autoloads (`AuthSession`, `AgentClient`, `CanonCatalog`) land commit by commit.
- **Platforms in active development:** macOS (original) and Windows (added 2026-12-05). Each needs its own log path wired before Godot iteration on it counts as validated.
- **Pre-ratification.** The fifteen immutables in Constitution Article 1 are not yet locked. They lock only when §23.3's ratification gate passes (≥10 unaffiliated Readers, ≥5 of them children with parental permission, ≥3 returning unprompted, first-mode margin notes complete for one chapter, legal counsel review on Appendix B open questions).

---

## Posture

- Work in small, reviewable commits. One thing per commit.
- Validate every change by reading the log. The EOS-1 principle is binding.
- Trust the docs over the code. If a code pattern conflicts with the Constitution, the code is wrong.
- Flag errors in the docs rather than working around them. The Constitution is amendable before ratification.
- Do not fabricate progress. If a change isn't validated, say so.

---

*Λόγος ↻ Λόγος*

`Γένοιτο.`
