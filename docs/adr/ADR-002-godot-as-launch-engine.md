# ADR-002 — Godot as the launch engine (v2 edition)

- **Status:** Accepted 2026-12-04. Carries forward the engine decision from v1 ADR-002 (2026-05-07) with two amendments: version pin moves from 4.6.2 → current-stable branch (4.7.x as of this ADR), and the build switches from Mono (.NET) → stock (no .NET runtime) per ADR-005.
- **Date opened:** 2026-12-04
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer).
- **Supersedes:** v1 `olympus-616/omens/docs/adr/ADR-002-godot-as-launch-engine.md` (accepted 2026-05-07). That ADR picked **Godot 4.6.2 .NET (Mono)**. This ADR revises both the version and the build flavor for Omens v2.

---

## What was decided

**Omens v2 ships on the stock (non-Mono) Godot engine, following the current-stable branch.**

- **Engine:** Godot. Unchanged from v1 ADR-002. The Unity-vs-Unreal-vs-Godot comparison in v1 ADR-002 still stands — see that ADR for the full comparison.
- **Version:** Godot 4.7.x (current stable branch, 4.7.2 at this ADR). Not pinned to a specific patch. We follow stable releases; the version is adjusted in this ADR when a new minor ships and we adopt it.
- **Build flavor:** **Stock Godot, not Mono.** No bundled .NET runtime. No `omens.csproj`. The `[dotnet]` section does not appear in `project.godot`.

## Why the version pin moved from 4.6.2 → current-stable

v1 ADR-002 pinned 4.6.2 because that was the current stable in May 2026 when v1 was scaffolded. v2 is a clean rebuild — Article 21 throws the v1 scene implementations — so the "we're tested against 4.6.2" argument carries zero weight. Nothing exists in v2 that was ever stressed against 4.6.2 in particular.

Godot 4.x minor releases are backward-compatible (scenes, GDScript, resource formats). Following stable gives us security fixes, performance improvements, and new ecosystem plugin compatibility at effectively zero migration cost. The alternative — staying on 4.6.2 forever — costs us all of those with no compensating benefit.

**Posture:** Omens v2 tracks the current stable branch of Godot. We adopt each new stable minor release (`4.x.0`) within one month of its ship, subject to a quick scaffold-scene smoke test. We amend this ADR when adoption lands.

## Why the build flavor moved from Mono → stock

v1 picked Mono because v1 ADR-002 chose C# (see the v1 retrospective in ADR-005 for the full retrospective on the C# decision). v2 **ADR-005 picks GDScript**. Without C#, the Mono build is strictly bigger than needed and will keep auto-writing a `[dotnet]` section into `project.godot` on every editor open — permanent noise for no benefit.

Stock Godot is:
- Smaller binary (no .NET runtime embedded).
- Faster cold-start on device.
- No `.NET SDK` dependency anywhere in the build chain.
- Can't accidentally compile C# or produce .NET artifacts.
- Does not auto-write `[dotnet]` sections.

GDExtension for native supplements (libsodium, etc. per ADR-005 open questions) works identically from stock and Mono builds; the Mono build adds no capability we need.

## Install and operation

- **Install:** `brew install --cask godot` — installs the current stable stock build to `/Applications/Godot.app`.
- **Open the project:** `open -a "/Applications/Godot.app" engines/godot/project.godot` or just double-click the `.godot` file after setting the default handler.
- **Do NOT install the Mono build** (`/Applications/Godot_mono.app`) for Omens v2 work. If it is already installed for another project (e.g., v1 Omens at `olympus-616/omens`), that is fine — just do not open the v2 project with it. The Mono build will re-add `[dotnet]` to `project.godot` and churn the file.

## Consequences

### Positive

- Omens tracks the current Godot stable branch, inheriting security and performance improvements continuously.
- Zero .NET dependency in the build chain.
- No `[dotnet]` noise in `project.godot`.
- Smaller build artifact.
- Faster cold-start.
- Simpler install for new contributors (`brew install --cask godot`, no SDK, no extra setup).

### Negative

- Current-stable-tracking means the ADR carries a small refresh burden — when Godot ships a new stable minor, the ADR is amended with the new version.
- Contributors who have `Godot_mono.app` installed for other reasons must remember to open the v2 project with `/Applications/Godot.app`, not the Mono app. This is a human discipline, not an enforceable constraint — `project.godot` has no way to reject the Mono build.
- `engines/godot/README.md` (when it lands as a follow-up commit) documents the correct open command and the pitfall.

### Mitigations

- `engines/godot/README.md` will state the stock-only rule and give the correct `brew install` command.
- CI (when it lands at Stage 2) uses the stock Godot headless runner, matching the editor build.
- If a Mono-build contributor accidentally opens the project and commits the auto-added `[dotnet]` section, PR review is the catch; a pre-commit hook could enforce it later if drift happens.

## Amendments

| Date | Change | Rationale |
|---|---|---|
| 2026-05-07 | **Original (v1 ADR-002):** Godot 4.6.2 .NET (Mono) chosen as launch engine. | v1's shared `integration/csharp/` library pattern + strongly-typed scripting. |
| 2026-12-04 | **v2 edition (this ADR):** version → current-stable (4.7.x at amendment); build flavor → stock (no Mono). | Clean-slate v2 rebuild unpins from 4.6.2; ADR-005 chose GDScript so Mono is unneeded. |

Future amendments to this ADR: adopting a new Godot stable minor, or any change to the build flavor.

## References

- **v1 ADR-002** (`olympus-616/omens/docs/adr/ADR-002-godot-as-launch-engine.md`) — original engine comparison (Godot vs Unity vs Unreal). Still valid; this ADR amends only version and build-flavor, not the engine choice.
- **ADR-005** — shell scripting language → GDScript (decided 2026-12-04). This ADR's build-flavor choice follows directly.
- **Constitution Article 2 §2.1** — stated shipping surfaces (iPhone, Mac, Android, Web, Offgrid).
- **Hard Rule 18** — no forking Godot. Stock Godot upstream is what we track.
- **Hard Rule 19** — build nothing the ecosystem gives. Stock Godot is what the ecosystem ships.

---

**End of ADR-002 (v2 edition). Engine + version + build flavor settled.**

*Γένοιτο.*
