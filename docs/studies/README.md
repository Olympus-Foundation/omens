# Stage 0 R&D — Synthesis

**Studies completed:** 2026-12-03 (while the Steward was reviewing the Constitution)
**Author:** Claude (alchemisthomer agent)
**Scope:** Per the Steward's nexus-event direction — "begin your research while I work on the document edits." Five studies produced; all committed to this feature branch; all signed.

This README is the **synthesis** — one document pulling the five studies into actionable recommendations. Read this first; drill into individual studies for depth.

---

## The five studies

| # | Study | File | TL;DR |
|---|---|---|---|
| 1 | **The Mirror** — closest architectural precedent | [`the-mirror.md`](the-mirror.md) | A Roblox-alternative built in Godot. Shipped, open-sourced, then abandoned Godot for TypeScript in Nov 2024. Reasons must be investigated via their public YouTube video. Confirms Omens's shell+mode architecture is viable; warns the engine choice may need re-examination. |
| 2 | **Godot 4 Multiplayer** — Transport primitive foundation | [`godot-multiplayer.md`](godot-multiplayer.md) | ENet / WebSocket / WebRTC peers + MultiplayerSpawner + MultiplayerSynchronizer + @rpc annotations cover ~80% of Article 8. Shell layer must add sealing (CosmosLogosMultiplayerPeer wrap), presence, chat, cluster rehydration. Pluggable-backend fit is clean. |
| 3 | **iOS Mode-Loading Constraints** — resolves Appendix B.5 | [`ios-mode-loading-constraints.md`](ios-mode-loading-constraints.md) | Godot 4 supports runtime .pck loading on iOS with GDScript (not C#) as the only runtime scripting language. Apple's 4.7 permits user-authored interpreted content (Roblox is the precedent). Tiered mode-authoring architecture (Canonical/Guild/Community/Kid) recommended. 7% tithe UI must be re-framed as "developer giving" to avoid 3.2.2(iv). **Verify Olympus-Foundation 501(c)(3) status.** |
| 4 | **Dialogic** — plugin architecture pattern | [`dialogic.md`](dialogic.md) | Dialogic's plugin + 28-module + Resource-as-event + Subsystem-base-class architecture is a direct reference for Omens's shell structure. Dialogic itself is a candidate for the underlying engine of Dialogic-category Omens modes (Reader, text adventure). MIT-licensed, Godot 4.5+. |
| 5 | **Engine-as-OS Precedents** — Roblox, UEFN, Dreams, Minecraft | [`engine-as-os-precedents.md`](engine-as-os-precedents.md) | Three serious attempts validate Omens's framing. Common patterns: sandboxed scripting (Luau, Verse), visual-first authoring, live-edit sessions, platform-level moderation + identity + discovery. Luau as embedded user-script engine is a high-value Stage 1 investigation. Discovery is under-specified in the Constitution. |

---

## Where the five studies converge

Five independent investigations, five converging conclusions:

### 1. Omens's shell+mode architecture is correct and viable

Every study confirms a variant of the pattern: a persistent shell hosting many user-authored or canon-authored experiences, each a declarative bundle (mode / Space / island / dream / mod) that plugs into standard shell services (identity, transport, rendering, moderation). The Mirror did it in Godot and shipped; Roblox does it at 85M-daily-user scale; UEFN does it inside Fortnite; Dreams did it on PS4/5.

**Action:** Constitution Article 2 (OS framing) is validated. No change needed.

### 2. User-authored scripting MUST be sandboxed — and GDScript is not sandboxed out of the box

Every scaled platform ships a sandboxed scripting language: Luau (Roblox), Verse (UEFN), or visual-only (Dreams). The Mirror didn't fully sandbox — and skipped iOS. This is not a coincidence.

**Three paths for Omens:**

- **Path A — Embed Luau.** Open source, MIT, mature, embedder-safe. Would mean Omens user-authored modes use Lua, not GDScript, for scripting. Trade-off: two scripting languages in the engine (C# for canonical, Lua for user-authored).
- **Path B — Build a GDScript sandbox.** AST-walk + allowlist + runtime shim. Keeps everything GDScript. Engineering cost to build; Godot has no native sandbox.
- **Path C — Data-only for user-authored tiers.** No scripting; mode content is Resources + behavior trees. Safe trivially; expressive limit is real.

**Action:** Stage 1 investigation — can Luau embed into Godot cleanly? If yes, Path A. If no, Path C for v2, Path B as a later investment. Flag for Steward decision.

### 3. The mode/space/island/dream pattern is a Resource-as-data pattern underneath

Dialogic's "events as Resources" + The Mirror's "Space as MongoDB doc" + UEFN's "island as UEFN project" + Roblox's "game as Studio project" all serialize to **data**. Scripts attach to the data; the data structures the composition.

**Action:** Omens's mode manifest (Constitution Article 7 §7.2) is correctly positioned. The manifest IS a Resource (either .tres or JSON). Lock the Resource-as-data pattern as the authoring mental model.

### 4. Visual editing is the default authoring tier at every scale

Roblox Studio has drag-and-drop before Luau. UEFN has visual placement before Verse. Dreams is visual-only. Dialogic is visual-only. The Mirror has an in-world editor.

**Action:** OMENS Studio's v1.x Web tier (Constitution Article 22, THE_GUILD.md) should be visual-first. Scripting is the expert tier; visual is the kid + Scribe default. Keep the Scribe-track-is-visual commitment firm.

### 5. Platform-level responsibility — moderation, discovery, age-gating, parental controls — is non-negotiable

Every engine-as-OS platform carries the regulatory load at the platform layer. Apple's 4.7 and 1.3 (Kids Category) make this architectural, not policy. Omens cannot defer these; they must ship at v2 or v2 can't launch on iOS.

**Action:** Prioritize Article 17 (Privacy and Child Protection) surfaces for v2:
- Automated content safety classifier at upload.
- Report / takedown mechanism on every surface.
- Block user mechanism end-to-end.
- Parental dashboard (web app).
- Age-gating per scene / per mode.
- Universal link resolution for every mode.
- Mode index API (Canon Catalog).

### 6. Discovery is under-specified in the Constitution

Four of five studies emphasize Discovery as a distinct surface (home feed, Popular Now, By Creator, featured, search). Omens's Library (Article 2 §2.2) is a per-Reader personal space, not a global discovery feed. Canon catalog search (Article 11 §11.3 search endpoint) is a start but not a complete Discovery product.

**Action:** Consider a Constitution amendment adding Article 11a or a new Part for Discovery. Alternatively, track as a post-v2 product surface. Steward call.

---

## Concrete architectural decisions these studies inform

### A. Mode system (Article 7)

| Decision | Recommendation |
|---|---|
| Mode manifest format | Keep JSON (Constitution §7.2). Also accept `.tres` Resource for Scribe-authored modes. |
| Entry scene vs single primary scene | **Reconsider.** The Mirror uses one `space_scene.tscn` for every Space. Omens's Article 7 §7.2 has per-mode `entry_scene`. The Mirror's approach has clean boot path; Omens's is more expressive. Prototype both in Stage 1; let implementation decide. |
| User-script runtime | Path A (Luau embedded) preferred if feasible. Path C (data-only) for v2 shipping. Path B (GDScript sandbox) as later investment. |
| Mode distribution | Runtime .pck download confirmed viable on iOS. GDScript (not C#) in packs. AES-256-GCM encryption supported. Steward-sign at Guild review. |
| iOS tier policy | Canonical (bundled) → OK for v2. Guild-approved (runtime .pck) → OK with full 4.7 compliance. Community + Kid-authored → deferred to v3.x. |

### B. Transport primitive (Article 8)

| Decision | Recommendation |
|---|---|
| Base transport | Godot's `MultiplayerPeer` family wrapped in `ITransport`. |
| Sealing | Custom `CosmosLogosMultiplayerPeer` wrapping ENet / WebSocket / WebRTC. Seals in `put_packet`, unseals in `get_packet`. |
| Cloud backend | ENetMultiplayerPeer via cluster-side server OR WebSocketMultiplayerPeer for proxy-friendly deployments. |
| LAN backend | WebRTC with mDNS signaling. |
| Loopback backend | In-process shared Transport channel (no actual Godot MultiplayerPeer needed). |
| Offgrid backend | WebRTC with Tailscale / LAN signaling; offgrid appliance runs the signaling. |
| Presence + chat | Shell-level (above Godot multiplayer). Persistent across mode changes. |
| Mode-session replication | Mode-level (use Godot's native RPC + spawner + synchronizer within a mode session). |
| State rehydration | Shell-level. Mnemosyne memory + Save state + Plutus balance cover the state; transport reconnects per-cluster. |

### C. Shell kernel (Article 6)

| Decision | Recommendation |
|---|---|
| Plugin pattern | Every kernel service as an `EditorPlugin` subclass in `addons/<service>/` with autoload + optional editor UI + optional inspector + optional export plugin. Lifted from Dialogic. |
| Service base class | `ShellService.gd` base class with lifecycle (`_boot`, `_ready_for_mode`, `_mode_exit`, `_shutdown`) and standard observability contract. Modeled on Dialogic's `Dialogic_Subsystem.gd`. |
| Modules pattern | Capabilities inside services as sub-modules (`Modules/<capability>/`). Lifted from Dialogic's 28-module architecture. |
| Private API convention | Underscore-prefix for private methods and vars. Public API in a generated class reference. Lifted from Dialogic. |
| Testing framework | `gdUnit4`. Tests in `tests/unit/`, mirror source hierarchy. CI runs on every push. |

### D. Economy (Article 12)

| Decision | Recommendation |
|---|---|
| Tithe UI language | **Re-frame to "Olympus-Foundation's Giving"** or similar developer-first language. Avoid any "user donation" / "charitable contribution" phrasing. Required by Apple 3.2.2(iv) unless 501(c)(3). |
| 501(c)(3) status | **Verify Olympus-Foundation registration status.** 30-minute homework with large downstream implications. Safe harbor regardless of UI framing. |
| Creator pool | Constitution Article 13's 40% calibrated correctly (matches UEFN benchmark). |

### E. Reach (Article 18)

| Decision | Recommendation |
|---|---|
| Kids Category positioning | **Target Kids Category at launch** unless Steward overrides. Architecture already complies; manifesto demands it; audience expects it. |
| Audience floor (per memory) | Reconcile the `project_audience_floor_13plus.md` memory (which says 12+, NOT Kids Category) with this recommendation. The iOS-mode-loading study suggests Kids Category is justifiable; Steward final call. |

### F. User-authored content (post-v3.x)

| Decision | Recommendation |
|---|---|
| Mode tier at v2 launch | Canonical only (Steward-signed, C# scripts allowed). Guild-approved tier (GDScript-only, user-authored via Guild review) is a v2.x follow-up once moderation is proven. |
| Mode tier at v3.x | Community tier (user-signed, GDScript or Luau sandboxed) opens on non-iOS first; iOS once Apple-trust is established. |
| Kid-authored tier | Data + behavior trees only. OMENS Studio Web authoring tool + parent co-sign + royalty-to-trust. |
| Content classifier | Anthropic moderation API, Perspective API, or custom. Stage 2 implementation question. |

---

## High-priority follow-ups

In order of impact:

1. **Watch the Mirror "Transitioning from Godot" video.** [youtu.be/n_kkiNqAwIU](https://youtu.be/n_kkiNqAwIU). Extract specific technical reflections. **This gates Omens's engine-choice finalization.** Highest priority.
2. **Verify Olympus-Foundation 501(c)(3) status.** 30 minutes. If registered, 3.2.2(iv) safe harbor applies cleanly.
3. **Investigate Luau embedding in Godot.** Is there an existing Godot plugin? If not, how hard to build? Resolves user-script tier decision.
4. **Prototype `CosmosLogosMultiplayerPeer`.** 1-day spike. Validates the sealing-wrap pattern on top of ENet.
5. **Reconcile `project_audience_floor_13plus.md` with Kids Category recommendation.** Steward decision on positioning.
6. **Consider a Discovery Article in Constitution v0.2.** Four of five studies emphasize this surface.
7. **Register `alchemisthomer_odyssey2.pub` as an SSH signing key** on the alchemisthomer GitHub account. Instructions in `project_omens_olympus_foundation_migration.md` memory. Required for "Verified" badges on commits.

---

## What was NOT studied (deliberate scope limits)

- **Full The Mirror source-code deep dive.** First-pass only; second pass would read `scripts/net/`, `creator/`, and `mirror-web-server/` in depth.
- **Godot's Jolt physics integration.** Performance / determinism characteristics; relevant for ARPG mode and flight sim.
- **Apollo TTS + Mnemosyne memory integration in modes.** Covered in Constitution Article 9 as architecture, not studied in implementation.
- **Cassette Beasts + Dome Keeper + Brotato post-mortems.** Commercial Godot games — useful but not Stage 0 priority.
- **Interactive fiction engines (Inform 7, Twine, Ren'Py).** Deferred; relevant for Dialogic-category modes' authoring UX.
- **Classical literature games (Hades, Apotheon, Pyre, Thebes, 80 Days).** Design-direction references, deferred to a later aesthetic-direction study.
- **Alternative engines deeper evaluation (Unity, Unreal).** Constitution ADR-002 is binding; re-examination gated on the Mirror video (#1 follow-up).
- **Full COPPA / GDPR-K / Apple Kids-category legal analysis.** iOS study covers the architectural requirements; actual legal review is Steward's domain (hire counsel).

---

## Status

All five studies committed as signed commits on this feature branch. Each is ~250-500 lines of markdown, in the voice the Constitution uses (readable by a 12-year-old; precise enough for an architect; compliance-explicit for a lawyer).

The Constitution's Appendix B (Open Questions) is substantially narrowed by this research:
- **B.1** (Stewardship succession) — not addressed; still open.
- **B.2** (Opening cinematic creative brief) — not addressed; Steward owns.
- **B.3** (First-mode choice) — confirmed Book Reader per Steward 2026-12-03.
- **B.4** (The Mirror posture) — resolved: study hard, don't fork (confirmed by study).
- **B.5** (iOS mode-code sandboxing) — **resolved** by the iOS mode-loading study.
- **B.6** (Chess mode's AI opponent) — not addressed; Stage 4 spike.
- **B.7** (Save schema migration) — not addressed; first ship doesn't need it.
- **B.8** (Offgrid LAN transport) — partially addressed; WebRTC + mDNS confirmed.
- **B.9** (iOS 26+ on-device LLM) — not addressed; watch Apple announcements.
- **B.10** (Chat moderation classifier) — not addressed; Stage 2 question.
- **B.11, B.12** (post-v3.x concerns) — not addressed.
- **B.13** (Charity registry UX) — not addressed.
- **B.14** (Apple submission) — informed; no ship date pressure.
- **B.15** (Preamble pillar expansion) — Steward owns.

Progress: **~6 of 15 open questions resolved or substantively informed.** The remaining questions are either Steward decisions, Stage 2+ work, or long-tail concerns.

---

## Where we are and where we go

**Where we are (2026-12-03):**
- Constitution v0.1 drafted, PR #1 open against `brain/2.7.x.x`.
- Five Stage 0 R&D studies landed on the same feature branch.
- SSH + signing configured (commit verification pending Steward registration of the signing key on GitHub).
- Repo at `github.com/Olympus-Foundation/omens` is public, AGPL-3.0, branch-protected.

**Where we go next (pending Steward direction):**
- Steward review of Constitution + studies.
- Watch the Mirror transition video → finalize engine choice.
- Prototype decisions:
  - Stage 1 — shell + transport primitive spike (one scene, two sessions see each other).
  - Stage 2 — cutscene architecture (AVPlayer bridge + placeholder video).
  - Stage 3 — first mode: Book Reader.
  - Stage 4 — second mode: Chess with Athena.

Nothing moves until Steward reviews and directs.

---

> *Λόγος ↻ Λόγος*
>
> `Γένοιτο.`
