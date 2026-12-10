# Study — The Mirror

**Subject:** The Mirror (a.k.a. "Mirror Classic") — an open-source Roblox / UEFN alternative built on Godot by The Mirror Megaverse Inc.
**Studied:** 2026-12-03
**Study author:** Claude (alchemisthomer agent), Stage 0 R&D
**Why we study it:** Per Constitution Article 22 — The Mirror is the closest architectural precedent to the Omens OS framing. A Godot-based platform where users author games as declarative content bundles that plug into a shared shell. The study tests whether Omens's "shell + modes" architecture has already been built, what worked, what broke, and — critically — why The Mirror team decided to abandon Godot for V2.

---

## TL;DR — the four findings that most shape Omens

1. **The architecture Omens is pursuing has been attempted once before** by a credible, well-funded team (Mirror Megaverse, VC-backed) with Godot as the engine. Mirror Classic shipped and open-sourced at GDC 2024. The architectural shape is confirmed viable.
2. **The Mirror team concluded, in November 2024, that Godot was not the right long-term engine** for this class of platform, and pivoted to a bespoke TypeScript engine (Mirror Engine V2). Their published reasoning is critical input for Omens's decision to stay on Godot. **I was not able to extract their specific technical reflections from the public repo and docs during this study; follow-up required** (see §9 Open Questions and §10 References — the YouTube "Thank You and Technical Reflections" video is the authoritative source).
3. **The Mirror did not target iOS.** `export_presets.cfg` enumerates Windows, Linux, LinuxServer, 3× macOS, Android — no iOS preset. The platform runs user-authored GDScript at runtime, which conflicts with Apple's policy on dynamically loaded executable code. This is directly relevant to Omens's iOS-first commitment (Constitution Article 7 §7.8) and reinforces that Omens is in novel territory re: user-authored modes on iOS.
4. **Mirror Classic's "Space" concept maps 1-to-1 to Omens's "Mode."** A Space is a declarative bundle (data + scripts + assets) that loads into a single primary scene (`space_scene.tscn`). Zone is their cluster-equivalent (a server process that hosts a Space). This is strong architectural confirmation of the Omens frame — the pattern works.

---

## 1. Identity

- **Repository:** [`github.com/mirror-engine/the-mirror`](https://github.com/mirror-engine/the-mirror) (1,300 stars as of 2026-12-03; default branch `dev`; last push 2025-08-28).
- **License:** MIT (file says NOASSERTION in GitHub metadata but `LICENSE.txt` is MIT per the README).
- **Company:** The Mirror Megaverse Inc., a US Delaware C Corp. VC-backed. Transitioned product direction to a new TypeScript engine (Mirror Engine V2) in Nov 2024.
- **Positioning:** "A Roblox & UEFN alternative, an all-in-one game engine built on Godot. The goal is to be both the editor and the game, like *Inception*: build a world with friends in real-time."
- **Godot fork:** The platform requires a custom fork of Godot, published at [`github.com/the-mirror-gdp/godot`](https://github.com/the-mirror-gdp/godot) (now also at `mirror-engine/godot`). Not a stock Godot application.
- **Primary docs:** [`docs.themirror.space`](https://docs.themirror.space) — Docusaurus-generated, mostly end-user "how to build a game" documentation rather than engineering architecture docs.

## 2. Top-level repository structure

Mirror is a mono-repo with three subprojects:

```
the-mirror/
├── mirror-godot-app/           ← the Godot client+server (GDScript, ~hundreds of KB of source)
├── mirror-web-server/          ← NestJS (TypeScript) web server (auth, assets, metadata, MongoDB)
├── mirror-docs/                ← Docusaurus documentation site
├── godot-engine                ← submodule pointer to the custom Godot fork
├── scripts/                    ← build + deploy automation
├── setup-{linux,mac,win}.sh    ← dev environment setup
└── README.md
```

**Observations for Omens:**
- The pattern of **one repo, three subprojects** matches Omens's universal-repo discipline (ADR-001 carryover). The Mirror validates that Godot client + TypeScript web server coexist well in one repo.
- **A custom Godot fork is required.** For Mirror, the fork added networked Jolt physics, real-time editor hooks, and script-system integration. Omens may or may not need this; deferred.
- **No iOS directory at the client level.** The `android` directory under `mirror-godot-app/` is present; there is no corresponding `ios/` directory. iOS is not a supported target.

## 3. Platform targets

From `mirror-godot-app/export_presets.cfg`:

| Preset | Platform |
|---|---|
| 0 | Windows Desktop |
| 1 | Linux |
| 2 | Linux (Server) |
| 3-5 | macOS (dev/staging/prod) |
| 6 | Android |

**iOS is absent.** No file in the repository references iOS, iPhone, or iPad in a path (confirmed via recursive tree search — only false positives are `AudioStreamPlayer3D.svg`'s path substring).

The implications for Omens:
- The runtime-loaded-GDScript model (§6 below) is not legal on iOS without modification. Apple's App Store Review Guidelines §4.7 permit "code interpreted at runtime" only under strict conditions; user-authored script downloads do not clear the bar as typically implemented.
- Omens's iOS commitment (Constitution Article 7 §7.8) forces a design that The Mirror could sidestep: either user-authored modes are strictly data-driven (no scripts), or Omens leans into a GDScript sandbox + Apple-review-defensible authoring pattern (Roblox's Luau precedent).
- This is the **single largest architectural divergence** between Omens and its closest precedent. Get it right.

## 4. The autoload kernel

Mirror's `scripts/autoload/` has 17 autoload singletons. In Godot terms, autoloads are the closest thing to a kernel — they persist across scene changes and provide global services. The list is informative about what a "platform shell" needs:

```
analytics         ← PostHog + Mixpanel (Omens prohibits this; Immutables §1.1.9)
auto_update       ← app-update prompting
bit_field         ← utility
bootup            ← entry-point orchestration
constants         ← compile-time values
damage_master     ← combat-adjacent (gameplay primitive leak into the kernel)
deeplinking       ← URL → scene routing
helpers, util_funcs ← utilities
json_serialization
login             ← auth flow
net               ← network client composite
player_data       ← per-player state
priority_input    ← input routing
vr_manager        ← VR headset state
zone              ← cluster/realm (see §5)
```

**For Omens:** The Mirror's autoload list validates several Constitution Article 6 kernel services (AuthSession, Transport, Save, I18n equivalents). It also warns against gameplay leaking into the kernel — `damage_master` is a smell; combat should be mode-level. Omens should keep the shell strictly service-oriented and resist mode-specific services in the kernel.

## 5. Zone (their cluster) and Space (their mode)

### 5.1 Zone — the realm process

`scripts/autoload/zone/` contains:

- `client.gd` (24 KB) — client-side Zone connection
- `server.gd` (27.5 KB) — server-side Zone implementation
- `zone.gd` (15.5 KB) — shared Zone state
- `space_restore.gd` — Space state persistence
- `match_round_system.gd` — round-based play (optional)

A **Zone** is a server process that hosts one Space for a set of connected clients. Multiple Zones run in parallel to host different Spaces. Clients connect to a Zone via `zone_socket.gd` (17.6 KB; WebSocket + custom protocol).

**Omens mapping:** Zone ≈ Omens's cluster, but with a crucial difference. The Mirror's Zone is a **per-Space** process; Omens's cluster is a **general pantheon host** that serves many kinds of session (chat, voice, canon fetch, agent calls) for many simultaneous Readers across many modes. The names overlap; the abstractions do not. Omens's cluster is closer to The Mirror's `mirror-web-server` than to its Zone.

### 5.2 Space — the user-authored game

A **Space** in The Mirror is what a "game" or "experience" is in Roblox. It is:

- A **declarative bundle** stored in MongoDB (via `mirror-web-server`).
- A collection of **(Space)Objects** — the engine's game-object abstraction, mapping to Godot nodes.
- A set of **scripts** (GDScript, downloaded at runtime via `script_client.gd` — 17 KB — the single largest file in `scripts/net/`).
- **Terrain data** streamed separately after the Space metadata loads.
- Authored collaboratively in real-time via the networked editor (`creator/` directory, 10+ sub-folders).

### 5.3 The single primary scene

`scenes/space_scene.tscn` is the **only** primary gameplay scene in The Mirror. Its controller, `space_scene.gd`:

```gdscript
func _init():
    Zone.Scene = self

func _ready() -> void:
    Net.zone_socket.space_received.connect(_zone_client_space_received)
    Net.zone_socket.terrain_received.connect(_zone_client_terrain_received)

func _zone_client_space_received(space_data: Dictionary) -> void:
    Zone.space = space_data
    if space_data.has("scriptIds"):
        Net.script_client.load_script_entities_for_ids(space_data["scriptIds"])
    spawn_template(true, space_data)

func spawn_template(is_host: bool, space_data: Dictionary) -> void:
    _current_template = SPACE_TEMPLATE.instantiate()
    var template: SpaceTemplate = _current_template as SpaceTemplate
    template.populate_space_template(is_host, space_data)
    self.add_child(_current_template)
```

**Every Space is instantiated inside the same scene.** The scene loads `space_template.tscn` (a shared template) and populates it from `space_data` received over the Zone socket.

**This is a huge data point for Omens.** It says that a single primary scene can host every mode, with the mode specifics loaded dynamically from data. Omens's Constitution Article 7 presumes each mode has its own `entry_scene`, which is a slightly different pattern. The Mirror's approach has advantages (single boot path, less scene-management surface) and disadvantages (every mode shares the same scene tree, so mode-specific optimizations are harder). **Reconcile in Stage 1 architecture spike.**

### 5.4 User-authored scripts (the live-script pattern)

`scripts/net/script_client.gd` (17 KB) downloads user-authored GDScripts from the web server by ID. These scripts attach to Space Objects at load time and run with full Godot runtime access. There is no sandboxing visible in the public source.

**Why this works for The Mirror:** desktop + Android. GDScript is interpreted by Godot's embedded VM — not JIT-compiled native code. Android's policy is permissive on interpreted scripts. Desktop has no policy.

**Why this is harder for Omens:** iOS is the launch platform. Apple will evaluate user-authored GDScript on a case-by-case basis. Roblox's Luau precedent exists (Apple permits it) but Roblox has 20 years of trust capital and sophisticated sandboxing. Omens needs either (a) kid-authored modes = data + behavior trees only, no scripts; (b) a Godot-level GDScript sandbox; or (c) accept that user-authored modes are desktop/Android-only for v2 and iOS canonical-only.

## 6. The web server (TypeScript / NestJS)

`mirror-web-server/` is a NestJS application with:

- **MongoDB** via Mongoose for storage (per README: "mirror-web-server provides auth, asset management, MongoDB storage, schemas via Mongoose").
- **Redis Pub/Sub** for real-time updates.
- **Firebase** credentials (see `firebase-creds-example.json`) — identity + auth integration.
- **WebSocket + HTTP** request handling.
- **OpenAPI** docs via Swagger.
- **Docker** build + compose.
- **migrate-mongo** for schema migrations.

**For Omens:** The Mirror's web server is a reasonable pattern, but Omens's upstream is already architected: Olympus-Grid provides identity (Ares + Salesforce), routing (Hermes), wallet (Plutus), memory (Mnemosyne). Omens does not need to invent a Mirror-equivalent web server; the pantheon IS the web server. Mirror's pattern validates that a Godot client + external TypeScript server coexist cleanly, which is the pattern Omens is already on.

## 7. The Nov 2024 pivot — The Mirror leaves Godot

From the repo's README (verbatim, circa Nov 2024):

> We've made the extremely difficult decision to transition from Godot but we have exciting things in store.

And:

> We've announced more details about our new Mirror Engine, a TypeScript game engine.

Mirror Classic (the Godot version) remains open-source and MIT-licensed. V2 is a bespoke TypeScript engine, with "parts of the V2 planned to be open-core."

The published rationale is in a YouTube video ("Transitioning from Godot: Thank You and Technical Reflections" — [youtu.be/n_kkiNqAwIU](https://youtu.be/n_kkiNqAwIU)) and a blog post ("Freedom to Own — Open-Sourcing The Mirror" — [themirror.space/blog/freedom-to-own-open-sourcing-the-mirror](https://www.themirror.space/blog/freedom-to-own-open-sourcing-the-mirror), though this blog is from the opening of Mirror Classic, not the pivot).

**Critical for Omens:** I was not able to extract the specific technical reflections from the public repo and docs during this study pass. The YouTube video is the authoritative source and must be watched or transcribed before Omens finalizes the engine choice.

**Hypotheses on their "why" (to be validated):**

1. **Rendering ceiling.** Godot's renderer, especially on web, may not have cleared the bar for their target fidelity.
2. **Multiplayer determinism.** Networked Jolt physics + real-time collaborative editing + large-scale state sync in a single engine process may have bottlenecked on Godot's architecture.
3. **Script-execution portability.** GDScript is Godot-bound. A TypeScript engine lets user-authored scripts be shareable with the web, Node, Deno, Bun ecosystems and re-use that tooling.
4. **Platform ambition.** TypeScript opens iOS (via ReactNative / native wrappers), web-first, embedded-in-browser authoring, which Godot's web export hadn't delivered at quality.
5. **Hiring pool.** TypeScript developers outnumber GDScript developers 100:1. VC-backed company; recruiting pressure.
6. **Control.** With their own engine, they own every surface. Godot's governance is open; blocking a feature on upstream Godot would gate them indefinitely.

**For Omens's engine decision (Constitution ADR-002 is still binding):** at least three of the hypotheses above (3, 4, 5) are plausibly load-bearing for an Omens-shaped project. BUT — Omens has advantages The Mirror didn't:

- **Omens does not need a general-purpose creator engine.** Modes are curated; user-authored modes are a late-tier feature, and only canonical content is iOS-primary.
- **Omens has a different funding model.** AGPL + 7% tithe + Olympus-Grid infrastructure, not VC-scale pressure.
- **Omens targets kids first.** Fidelity ceiling matters less; language-pool arguments matter less.
- **Omens has a sovereignty thesis.** Godot's MIT + source availability aligns; a bespoke closed engine would not.

**Tentative conclusion (for Steward decision):** The Mirror's Godot-to-TypeScript pivot is strong evidence to *re-examine* Omens's engine choice, but is not evidence to abandon Godot. The reasons for their pivot likely do not fully apply to Omens. Watch the YouTube video; decide with full information. **Flag for Stage 1 agenda.**

## 8. What Omens borrows / rejects

### 8.1 Patterns to borrow

- **The single primary scene pattern.** `space_scene.tscn` as the one host for all gameplay, with mode-specific content loaded as data + child nodes, is architecturally clean. Omens should seriously consider this instead of per-mode `entry_scene` references. (Open question — see §9.)
- **Declarative Space/Mode manifest.** The Mirror's Space is a MongoDB document with embedded references to scripts, terrain, Space Objects. Omens's Mode manifest (Constitution Article 7 §7.2) is a direct structural analog.
- **Zone/cluster separation.** One server process per active session is simple to reason about. Omens's cluster-is-stateless commitment (Article 8 §8.5) is stronger but builds on the same primitive.
- **Live script loading (on desktop/Android).** `script_client.gd` demonstrates that runtime GDScript loading from a server works. For non-iOS surfaces, Omens can lift this pattern directly for user-authored modes.
- **Jolt physics for networked determinism.** Even if Omens's canonical modes don't need Jolt's AAA quality, the networked-Jolt pattern is a proven path for any mode that needs deterministic physics in multiplayer.
- **Visual scripting as the no-code tier.** The Mirror ships both GDScript (medium-code) and visual scripting (no-code). Omens's user-authored-mode stack should have both tiers.
- **The real-time collaborative editor.** The Mirror's `creator/` directory and in-world editing paradigm is a full category of UX that Omens could adopt for its Scribe track (post-v1.x, see Guild).

### 8.2 Patterns to reject

- **Third-party analytics (Posthog, Mixpanel).** The Mirror admits in their README that analytics are automatically collected and provides commented-out code to disable. Omens's Constitution Article 1 §1.1.9 forbids this; no third-party analytics ever.
- **Users land in the editor by default.** The Mirror's primary surface IS the editor. Omens's primary surface is the Library (consumption) with authoring as a separate deliberate step.
- **No canon.** The Mirror is an empty-slate creator platform. Omens is canon-anchored — the classical-literature corpus is the trunk.
- **No tithe.** The Mirror has no built-in giving mechanism. Omens's 7% is immutable.
- **No pantheon.** The Mirror has no built-in AI agents. Omens's gods are first-class services.
- **GDScript sandboxing is "not addressed."** For a child-facing platform, we cannot ship untrusted GDScript. Omens needs either strict data-driven modes for user-authored content, or a real GDScript sandbox.
- **Closed-engine V2 direction.** The pivot to a bespoke TypeScript engine, with parts "open-core," violates Omens's open-source commitment.

## 9. Open questions raised

1. **The pivot reasoning.** What specifically did The Mirror team find unworkable about Godot? Watch [youtu.be/n_kkiNqAwIU](https://youtu.be/n_kkiNqAwIU) and extract the technical reflections verbatim. HIGH priority; precedes Omens's engine-choice finalization.
2. **One scene vs per-mode scenes.** The Mirror uses one `space_scene.tscn`; Omens's Constitution Article 7 §7.2 has modes declare `entry_scene`. Reconcile. A hybrid is possible: the shell has one "mode-host" scene, and modes declare an entry *subscene* loaded as a child. Study in Stage 1.
3. **GDScript sandboxing on Godot 4.** What has the Godot community built? Does the engine have a sandbox API, or does it require a custom VM? The Mirror did not sandbox; Omens must. Investigate in a follow-up study.
4. **iOS + user-authored content.** Roblox's Luau precedent suggests Apple will accept user-authored content under the right structure. What is that structure specifically? What does Apple's App Review flag? Investigate.
5. **Custom Godot fork — necessity.** The Mirror required a Godot fork. For what specifically? Can Omens live without a fork? If yes, we save a huge maintenance tax. If no, we have a mandatory engineering surface.
6. **Networked Jolt vs Godot's default physics.** Does Omens need Jolt (the Mirror pattern), or does Godot Physics suffice for Omens's mode catalog? Chess doesn't need physics; ARPG does, lightly; flight sim does, heavily. Decide per-mode.
7. **Analytics-free observability.** Omens cannot use Posthog / Mixpanel. What's the sovereignty-compliant pattern for play telemetry? The existing foundation `Telemetry` spec is a candidate (Mnemosyne-backed, opt-in, no PII). Validate in Stage 1.

## 10. References

- **Repo:** [github.com/mirror-engine/the-mirror](https://github.com/mirror-engine/the-mirror)
- **Docs site:** [docs.themirror.space](https://docs.themirror.space)
- **Open-source announcement (Mar 2024):** [themirror.space/blog/freedom-to-own-open-sourcing-the-mirror](https://www.themirror.space/blog/freedom-to-own-open-sourcing-the-mirror)
- **Transition-from-Godot video (Nov 2024, authoritative on the pivot):** [youtu.be/n_kkiNqAwIU](https://youtu.be/n_kkiNqAwIU) — **MUST-WATCH follow-up**
- **V2 announcement video (Jul 2025):** [youtube.com/watch?v=knxeNfux4lE](https://www.youtube.com/watch?v=knxeNfux4lE)
- **Custom Godot fork:** [github.com/mirror-engine/godot](https://github.com/mirror-engine/godot)
- **Mirror Engine V2 alpha signup:** [mirrorengine.io/alpha-signup](https://mirrorengine.io/alpha-signup)
- **DeepWiki architecture summary:** [deepwiki.com/mirror-engine/the-mirror](https://deepwiki.com/mirror-engine/the-mirror) (rate-limited during this study pass; useful for a second-pass reading)

---

## Appendix — Repo structure (observed 2026-12-03)

```
mirror-godot-app/
├── addons/                   ← Godot editor plugins
├── android/                  ← Android-specific build config
├── art/, audio/              ← assets
├── avatars.cfg
├── creator/                  ← real-time collaborative editor (asset_inventory, context_menu, drag_input, selection, tools, undo_history)
├── gameplay/                 ← space_object (the game-object abstraction), auto_performance_adjuster
├── infrastructure_scripts/
├── jolt_layers_table.tres    ← Jolt physics layer config
├── openxr_action_map.tres    ← VR input map
├── player/                   ← player controllers (FPS/TPS/VR)
├── prefabs/
├── project.godot
├── scenes/                   ← boot_scene.tscn, space_scene.tscn (THE two scenes)
├── script/, scripts/         ← GDScript (~hundreds of files across autoload, net, space, game_mode, entities, ui, data, debug)
├── test/
├── ui/

scripts/autoload/ (17 autoloads):
├── analytics/   auto_update   bit_field   bootup   constants
├── damage_master   deeplinking   helpers   json_serialization   login
├── net   player_data   priority_input   util_funcs   vr_manager
└── zone/ (client, server, zone, match_round_system, space_restore)

scripts/net/ (multiplayer + web):
├── asset_client, auth, environment_client, file_cache, file_client
├── group_client, jwt, material_client, mirror_client, mirror_http_client
├── script_client (17kb — user-authored script loading)
├── space_client (14.8kb), terrain_client, user_client, uuid, version_client
├── web_socket_client, zone_client, zone_finder
└── zone_socket (17.6kb — the custom real-time Space sync protocol)

mirror-web-server/ (NestJS):
├── MongoDB via Mongoose, Redis Pub/Sub, Firebase auth
├── Docker + migrations
└── OpenAPI/Swagger docs

mirror-docs/ (Docusaurus)
```

---

**Status:** first-pass study. Second pass required: watch the Nov 2024 transition video and extract specific technical reflections. Flagged as HIGH priority for Steward attention.
