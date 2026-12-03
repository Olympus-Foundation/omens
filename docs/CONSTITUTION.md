# THE OMENS CONSTITUTION

**Founding document of Omens — the operating system for classical-literature-powered play.**

- **Version:** v0.1 — draft (unratified)
- **Authored:** 2026-12-03
- **Steward:** G. W. Homer (@alchemisthomer)
- **Status:** Open for review; subject to amendment before ratification; load-bearing on all v2 design decisions
- **Upstream:** [`MANIFESTO.md`](MANIFESTO.md) — the manifesto remains the only document upstream of this one
- **License:** GNU AGPL v3

---

## A note on how to read this document

The Omens Constitution is written to be read by four audiences at once:

1. **A twelve-year-old** who wants to understand what this thing is and why it exists.
2. **A senior technical architect** who needs enough precision to build the system.
3. **A game designer** who needs the pattern language for designing modes.
4. **A COPPA / GDPR-K / Apple Kids-category lawyer** who needs the compliance surface spelled out.

Every article follows the same structure to serve all four:

- **Opening prose** — written in the manifesto's register. Short declarative sentences. A twelve-year-old reads here.
- **Sub-sections (§x.y)** — structured content. Architects and designers read here.
- **Promises** — the committed invariants that compile out of the article. Lawyers read here.

If you only have five minutes: read the Preamble, Article 1 (*Immutable Concepts*), and Article 2 (*What Omens Is*). Everything else elaborates.

---

# Preamble

> *Freedom from tyranny.
> Reduction of suffering.
> Inspiration of ideal archetypes.
> Awareness of civilization anchors.
> Building your own future.*
>
> **Omens is the compiled form of these commitments.**

---

**Freedom from tyranny.** Sovereignty is the foundation, not a feature. Your data, your library, your pantheon, your keys, your choice of provider — all under your hand. None rented from a power that can revoke them.

**Reduction of suffering.** Seven percent of every dollar routes to a cause the player chose, before any party sees the money. Generosity compiled into code, not left to good intention. The economy of the soul replaces the economy of the wallet.

**Inspiration of ideal archetypes.** Odysseus. Aeneas. Arthur. Krishna. Christ. Virgil. The patterns a child's soul recognizes. Available to every child, in every mother tongue, forever. The heroes outlasted every empire that tried to replace them; Omens is their playable vessel.

**Awareness of civilization anchors.** Homer. Virgil. Vyasa. Lönnrot. Milton. Dante. Malory. Ferdowsi. The great books are the memory of what humanity has already solved. To know these anchors is to know what cannot drift.

**Building your own future.** The child is not a consumer. Read → play → write → contribute → tithe → repair. The Reader becomes Scribe. The Scribe becomes Mentor. The Mentor builds the next pantheon. Agency is the game's first mechanic and its last. There is no last contributor.

**The Word that does not burn.** Public-domain literature has outlived every empire, every regime, every market. It is unburnable. Omens is its vessel into the age of AI — the AI that generates, the AI that counsels, the AI that teaches — grounded always in what has already proved itself across millennia.

**The infinite recursion.** Every new book multiplies every old book. Every new charity multiplies every transaction. Every new child who writes the next chapter multiplies those who come after. The architecture itself participates in the compounding. No ceiling. No end.

---

# Table of Contents

- **Part I — Identity**
  - Article 1 — Immutable Concepts
  - Article 2 — What Omens Is
  - Article 3 — The Reader
  - Article 4 — The Pantheon
  - Article 5 — The Steward and the Guild
- **Part II — Architecture**
  - Article 6 — The Shell Kernel
  - Article 7 — The Mode System
  - Article 8 — The Transport Primitive
  - Article 9 — The Agent Bridge
  - Article 10 — The Cutscene Architecture
  - Article 11 — The Canon
- **Part III — Economy & Social Contract**
  - Article 12 — Shells, Tithe, and Plutus
  - Article 13 — Kleos
  - Article 14 — Multiplayer as First-Class
- **Part IV — Sovereignty**
  - Article 15 — Local-First, Offline, Offgrid
  - Article 16 — Content Provenance and Signing
  - Article 17 — Privacy and Child Protection
- **Part V — Reach**
  - Article 18 — Accessibility and Age-Inclusivity
  - Article 19 — Forward Compatibility
- **Part VI — Discipline**
  - Article 20 — Hard Rules
  - Article 21 — What We Keep, What We Throw Away
  - Article 22 — Reference Projects
- **Part VII — Change**
  - Article 23 — Amendment Process
- **Appendices**
  - A — Glossary
  - B — Open Questions
  - C — Related Documents
  - D — Versioning and Change Log
  - E — What Omens Was (v1 state, frozen for reference)

---

# PART I — IDENTITY

## Article 1 — Immutable Concepts

Some things in Omens cannot change. Not because tradition forbids it, but because changing them would turn Omens into a different thing wearing its name.

The enumerated list below is the unamendable core. Everything else in this constitution is amendable with discipline (Article 23). The things below are not.

### §1.1 The immutables

1. **The preamble.** The seven pillars above. The words may be rewritten for clarity; the commitments may not be weakened.
2. **The 7% tithe.** `TitheMath.RatioPpm = 70_000`, banker's rounded, with the leftover accumulator closing sub-cent drift. Three canonical test cases pin the semantics in code. Never move this value. Never zero it. Never swap the accumulator sign.
3. **Open source.** Omens ships under GNU AGPL v3. The repository is public. Network-facing code discloses source. Forks are welcome; closures are not.
4. **The source-text fidelity rule.** Quotations from canonical literature are retrieved from attributed public-domain translations, never generated by a language model. Mentors may paraphrase, summarize, or introduce — never freestyle source text under attribution.
5. **Pantheon-bounding.** Athena does not appear in the *Aeneid*. Virgil does not appear in the *Odyssey*. Christ does not appear in Homer. Each book's pantheon is sealed; cross-pollination happens through the Reader's satchel, not through dialogue.
6. **Public-domain-only canon.** Omens's canonical catalog is built exclusively from public-domain source works and properly licensed translations. No copyrighted canon enters the catalog without explicit license.
7. **The Reader is one per player, forever.** One Olympus-Grid identity equals one Reader. Reader models are wardrobe; the Reader is identity. Never fork the Reader into "accounts" or "characters."
8. **No advertising.** No third-party advertisements of any kind, at any time, in any mode, on any surface. Not now, not later.
9. **No telemetry without consent.** Metering of billable events (Plutus) is mandatory and sovereign. Engagement telemetry is opt-in. Personally identifiable information never leaves the device without the player's explicit, specific, revocable consent.
10. **No AI voice-acting of children.** Children's voices in Omens come from human performers with consent. This is both a child-safety commitment and a labor commitment.
11. **Child safety minimums.** Age-appropriateness enforcement on every scene. Parental consent flows for under-13 contributors. Mentor safety rails (Athena never gives medical advice). These minimums only ratchet up, never down.
12. **The Logos grounding of AI.** Generative AI inside Omens speaks from what has already proved itself across millennia. Mentors are RAG-grounded in approved translations. The AI's role is to counsel, teach, and generate *within* the canon — never to invent a new canon that bypasses it.
13. **Sovereignty by construction.** User credentials never reach the LLM. The sealed envelope is the only mechanism for AI-to-tool invocation. Device-first; cloud opt-in.
14. **The library remembers.** Every player's library accumulates permanently. Trophies, companions, books-read, kleos earned — none of this is purgeable except by the player themselves.
15. **No ship-date pressure compromising correctness.** Omens ships when it is ready. "Ready" is defined by the constitution, not by a calendar.

### §1.2 How immutables change

They don't. Articles 2–22 may be amended with discipline. Article 1 cannot be amended; it can only be extended (adding new immutables) or clarified (improving wording without weakening commitment). Removing an immutable requires rewriting the Omens Constitution under a new name; the name "Omens" travels with its immutables.

### Promises

- The fifteen immutables in §1.1 are the unamendable core.
- The preamble is the kernel; the immutables are its enumerated promises.
- Any proposed change to any immutable requires either (a) rejection, or (b) forking Omens into a different project under a different name.
- An immutable may be added if it strengthens the preamble; never removed if it binds on child-safety, sovereignty, or source-text fidelity.

---

## Article 2 — What Omens Is

Omens is not a game. Omens is an **operating system** whose purpose is to let anyone — and especially any child — enter the great literature of every civilization and *play* inside it.

iPhone is an operating system; TikTok is an app that runs on it. Omens is an operating system; *Diablo-style ARPG inside the Odyssey* is an app that runs on it. *Chess with Athena* is another app. *Reading the Iliad with a mentor whispering in the margins* is another. *A flight simulator across the plains of Ilium* is another. The apps are called **modes**. The operating system is the **shell**. The shell is Omens.

This framing is load-bearing. Everything downstream — architecture, economy, multiplayer, sovereignty, content — serves it.

### §2.1 The shell / mode distinction

The **shell** is the Omens kernel: identity, cluster selection, transport, agent bridge, canon catalog, cutscene player, wallet, library hub, provenance, mentor, save, i18n, accessibility. The shell is shipped with the app, versioned, signed by the Steward.

A **mode** is a declarative bundle that plugs into the shell: scenes, scripts, assets, control scheme, HUD layout, services needed, mentor-mode, MP contract. Modes may be bundled with the app, downloaded from the Canon API, or authored by players.

The shell knows nothing about chess, ARPG, or text adventure specifics. Modes know nothing about identity, transport, or wallet specifics. They meet at a stable interface defined in Article 7.

### §2.2 The Library as home screen

The player's **Library Hub** is Omens's home screen. Every mode begins and ends in the Library. The Library:

- Visualizes the Reader's accumulating self — books read, trophies mounted, companions befriended, causes chosen, kleos earned.
- Hosts the mode selectors (bookshelves, interactables, portals).
- Hosts the pantheon's reachable services (Athena statuette, Apollo solar disc, Chronos astrolabe, Atlas celestial orb, etc.).
- Is customizable over time — your library in 2027 looks different from your library in 2026 because you've lived different books.
- Is eventually social — friends may visit your library (Article 14).

### §2.3 The Reader as user profile

The player's single identity across every mode, every scene, every book, every session. Defined fully in Article 3.

### §2.4 The Pantheon as system services

The gods are Omens's system services. Athena is the mentor. Apollo is TTS and soundtrack. Mnemosyne is persistent memory. Plutus is the wallet and tithe accountant. Chronos is schedule and progress. Hermes is routing. Ares is the security perimeter. Hephaestus is the forge. Atlas is the world-builder. Each god is reachable from any mode through the Agent Bridge (Article 9). Defined fully in Article 4.

### §2.5 Shells and the social contract

Shells (🐚) are the OS-level credit. The 7% tithe is the OS-level social contract. Both are cross-mode: a chess win and an ARPG kill both route through the same wallet. Defined fully in Article 12.

### §2.6 The analogy is not metaphor; it is architecture

When this document calls Omens an "operating system," the claim is literal:

- The shell has a kernel (Article 6).
- Modes have a manifest format (Article 7).
- The pantheon are system services with well-known interfaces (Article 9).
- Content is first-class data (Article 11).
- There is a store (modes, canonical and user-authored) and a marketplace (Article 13).
- There is a permissions model (Article 17).
- There are accessibility system calls (Article 18).
- There are forward-compatibility guarantees (Article 19).

If this reads like Apple's platform design documentation at times, that is correct. The genre fits.

### Promises

- Omens is an operating system whose apps are modes. This framing is immutable in spirit (Article 1); the elaboration here is amendable.
- The shell hosts modes but is never specialized to any one mode.
- The Library Hub is the perpetual return point for every mode.
- No mode may bypass the shell's kernel services. No kernel service may be aware of any specific mode.
- The analogy to Apple/Roblox/Fortnite-Creative/Dreams is intentional. Omens is positioned in that genre, not in the single-game genre.

---

## Article 3 — The Reader

The Reader is the player. Not *played by* the player — *is* the player. The Reader is the persistent identity across every book, every mode, every session, every year.

### §3.1 Identity

The Reader's canonical identity is the player's Olympus-Grid `Identity` record. A player has exactly one Reader, forever. Readers are not forked, aliased, deleted on request without full account deletion, or shared.

### §3.2 Visual (the wardrobe)

The Reader's *appearance* is a Reader model — a skinned humanoid rig stored under `assets/reader_models/<slug>/`. Models are wardrobe, not identity. A player may change their Reader model whenever they wish; the Reader remains the same Reader.

Canonical Reader models ship with the app (Narcissus, as the prototype; additional ethnicity- and culture-distinct models land over time). User-generated Reader models are a future TurtleShell.ai feature (post-v2.0). No Reader model carries ethnic labels in the UI; cultural inspiration is documentation only.

### §3.3 Possession (how the Reader enters a book)

When the Reader opens a book portal in the Library, they enter the book by *possessing* its hero (Odysseus in the Odyssey, Aeneas in the Aeneid, Arthur in the Arthurian cycle). The Reader's consciousness jumps into the hero's body for the duration of the scene. On return to the Library, the Reader is themselves again.

Possession preserves identity: anything the Reader *collects* while possessing a hero belongs to the Reader, not the hero. This is the architectural foundation of cross-book pollination (Article 11, §11.5).

### §3.4 The satchel (what the Reader carries)

The Reader has a satchel — a persistent per-Reader inventory of `ItemInstance` objects. Every pickup is a unique instance; two pickups of the same item type are two distinct instances. The satchel is cross-mode and cross-book: an item collected as Aeneas in Troy is in the satchel when the Reader next possesses Odysseus in the Cyclops cave.

### §3.5 The library (what the Reader keeps)

The Library Hub is the Reader's accumulating self-image. Books finished appear on shelves. Trophies mount on the wall. Companions befriended become summonable. Achievements unlock new portals. The Library is the Reader made visible.

### §3.6 The chosen cause (what the Reader stands for)

Every Reader has a chosen cause from the Cosmic 7 (Oceans, Water, Food, Healthcare, Shelter, Education, AI for Those in Need). The 7% tithe routes to that cause on every transaction. The Reader's cause is displayed in the Library and surfaced in receipts; it is part of who the Reader *is* in the economy.

### §3.7 The Reader is portable

A Reader created on an iPhone is reachable from the Mac app, the offgrid appliance, the web app, and any future surface. The Reader's state (Library, satchel, kleos, cause, books-read) is portable across surfaces via Olympus-Grid sync. Local-first is the default (Article 15); cloud sync is opt-in.

### Promises

- One Reader per player, forever. This is immutable (Article 1, §1.1.7).
- The Reader's identity is the player's Olympus-Grid identity.
- Reader models are wardrobe; swapping a model does not create a new Reader.
- The satchel, library, kleos, and chosen cause belong to the Reader, not to any hero the Reader possesses.
- The Reader is portable across every surface Omens runs on.
- The Reader's state is deletable only by the player themselves, via explicit account-deletion flow. No silent purges.

---

## Article 4 — The Pantheon

The pantheon are Omens's system services. Each god is an **achievable large-language-model with tools** — a persona, a voice register, a capability scope, and a set of RAG anchors in the source-text corpus they inhabit.

### §4.1 The gods and their roles

| God | Role (mythological) | Role (system service) |
|---|---|---|
| **Athena** | Strategy, wisdom, counsel | The mentor. In-world NPC when present in a book; out-of-world counselor otherwise. Explains, asks, recognizes the Reader. |
| **Apollo** | Music, poetry, prophecy | Text-to-speech + music composition. Narration in cutscenes. Scene soundtrack. |
| **Mnemosyne** | Memory | Persistent memory across sessions. The mentor remembers. |
| **Plutus** | Wealth | The wallet of record. Tithe accounting. Subscription state. Ledger. |
| **Hermes** | Communication, routing | Request routing across the pantheon. The message carrier. |
| **Ares** | War, perimeter | The security perimeter. JWT verification. Cosmos-logos handshake gate. |
| **Hephaestus** | Forge, craft | Content generation for crafting / forge mechanics. The maker's assistant. |
| **Atlas** | Charting worlds | The world-builder. Produces `WorldManifest` JSONs that the shell hydrates into 3D scenes. |
| **Chronos** | Time, schedule | Progress tracking. Quest board. Scheduled content delivery. |
| **Asclepius** | Healing | Wellness and health-adjacent counsel. Scoped. Never prescriptive. |
| **Poseidon** | Tools, MCP | External tool invocation (Salesforce, Google, GitHub, etc.) when authorized. |

Additional gods arrive as the pantheon grows. The list is extensible; each addition requires a cosmos-logos manifest, a persona spec, a capability scope, and a Steward sign-off.

### §4.2 Persona discipline

Each god has:

- A **persona manifest** served at `/.well-known/cosmos-logos.json` on their endpoint — identity, cryptographic keys, capabilities, system prompt.
- A **voice register** documented in natural language (Athena: Homeric formal; Virgil: medieval allegorical; Apollo: musical, lyric; etc.).
- A **capability scope** that is unchangeable at runtime without a new persona manifest. Athena counsels; she does not give medical advice. If a child asks Athena a medical question, Athena directs them to Asclepius.

The Steward owns persona manifests for canonical gods. Community-authored personas (Scribe track; Article 5) go through Guild review. A persona cannot be updated silently; changes to a god's persona manifest produce a new version with a change record.

### §4.3 Pantheon-bounding (immutable, Article 1, §1.1.5)

Each book declares which god(s) manifest in it via `content/books/<slug>/book.json`'s `mentor` field. Athena cannot appear in the *Aeneid* because Virgil is the Aeneid's mentor; the content layer refuses to render her in that book's scenes. This is enforced at the engine adapter layer and at CI validation time.

The exception is the meta-game: in the Library Hub, in TurtleShell.ai, in the player's accumulating council, the player encounters many gods from many books. The accumulation is polytheistic; each individual book stays sealed.

### §4.4 How a mode reaches a god

Through the Agent Bridge (Article 9). No mode directly calls a god's endpoint. The shell's `AgentBridge` provides an interface:

```csharp
var athena = AgentBridge.Resolve("athena");
var response = await athena.AskAsync(prompt, context, ct);
```

Routing (via Olympus-Grid, or direct BYOK) is a shell concern, not a mode concern. The mode simply knows it is talking to "athena" and gets Athena's voice back.

### §4.5 RAG grounding

Every god is RAG-grounded in a corpus. Athena's corpus is the approved translations of Homer plus her broader classical attestations. Virgil's corpus is the Aeneid plus the Divine Comedy plus Latin didactic tradition. Apollo's corpus is Greek lyric poetry plus musical theory. Asclepius's corpus is classical medical attestations plus a modern safety overlay.

Gods do not freestyle source text (immutable, Article 1, §1.1.4). A god may paraphrase a canonical passage in their own voice; a god may introduce a quoted line retrieved from their corpus; a god may not generate a line and attribute it to Homer.

### §4.6 The pantheon knows the player

A load-bearing design goal: when a child talks to Athena for the thirtieth time, Athena *recognizes* them. She knows what books they've read, what causes they've chosen, what trophies they carry, what they've asked her before. This is the Mnemosyne contract (Article 9, §9.3). It is one of the system's magical moments (Article 10, §10.4).

### Promises

- The pantheon list in §4.1 is extensible; the gods named there are canonical and may not be removed, only clarified.
- Each god's persona is versioned, signed, and change-logged.
- Pantheon-bounding is enforced at the content layer and the engine adapter.
- RAG grounding is the only mechanism for source-text quotation in god dialogue.
- The pantheon knows the player through Mnemosyne; this is not an opt-in feature, it is the pantheon's defining property.

---

## Article 5 — The Steward and the Guild

Omens has a governance structure. It is not democratic. It is not corporate. It is a Stewardship with a Guild beneath it.

### §5.1 The Steward

The Steward is the final authority on:

- The manifesto (upstream of this constitution).
- The constitution itself (ratification, amendment, Article 23).
- The immutables (Article 1).
- The canon catalog (what books enter, in what order).
- The charity registry (who receives tithe routing).
- The engine choice (currently Godot; changing engines requires a Steward-signed ADR).
- Any change that crosses two or more articles of this constitution.

The Steward is initially G. W. Homer (@alchemisthomer). Succession is addressed in §5.6.

### §5.2 Maintainers

Maintainers own subsystems. A maintainer owns, for example, "the mode system in the shell," or "the Godot engine's content adapter," or "the integration/csharp library."

Maintainers have merge authority on their subsystem's PRs with reviewer sign-off; they do not have authority to amend the constitution or alter immutables.

### §5.3 The Guild of Scribes

The Guild is the community of contributors. Eight tracks, per [`THE_GUILD.md`](THE_GUILD.md):

- **Engineer** — writes engine code.
- **Scribe** — writes content (books, scenes, items, NPC dialogue).
- **Artist** — creates 3D models, textures, UI art.
- **Composer / Sound Designer / Voice Artist** — audio.
- **Translator / Scholar** — curates source-text translations.
- **Charity Steward** — proposes and curates charities.
- **Mentor (Agent Maintainer)** — tunes a god's persona.
- **Mode Maker** — creates playable modes (post-v3.x tooling).

Each tier has its own onboarding, review path, and economic share (Article 13).

### §5.4 Scholars

Scholars are credentialed reviewers for source-text decisions — translation approval, attribution verification, copyright status. A Scholar's sign-off is required for any PR that modifies `assets/source_texts/MANIFEST.md`.

### §5.5 Charity Stewards

Charity Stewards propose additions to the charity registry. Each proposed charity requires 501(c)(3) or international equivalent verification, a child-safety attestation, and a mission-alignment review. Steward sign-off is final.

### §5.6 Succession

Stewardship succession is not addressed in v0.1 of this constitution. An amendment specifying succession must be ratified by the current Steward before their incapacity or departure. Until that amendment exists, Omens's continuity depends on the Steward's personal continuity. This is a known gap and is a priority for v0.2 of the constitution.

### Promises

- The Steward is the final authority on amendments, immutables, canon, charity, and engine.
- Maintainers have merge authority on their subsystems with reviewer sign-off.
- Scholars gate source-text additions.
- Charity Stewards gate charity additions.
- Succession is a known unfinished article; the current Steward's continuity is a single point of failure until §5.6 is amended.

---

# PART II — ARCHITECTURE

## Article 6 — The Shell Kernel

The shell is Omens's kernel. It provides the services every mode may assume are present and functional. A mode that calls a kernel service may trust that service's documented contract; the shell may re-implement a service without breaking the mode if the contract is preserved.

### §6.1 The service list

The shell kernel provides, at minimum, the following services. The list is extensible (new services may be added via amendment); services may not be silently removed.

| Service | Role | Minimum contract |
|---|---|---|
| **AuthSession** | Identity + JWT auto-refresh | Always returns a fresh access token or null if unauthenticated. Single-flight refresh. |
| **IdentityNodes** | Identity store selection | Enumerates available identity stores (app, beta, scratch, offgrid, localhost) and provides a selection UI. |
| **ClusterRegistry** | Realm selection | Enumerates available clusters, provides selection, rehydrates session against any cluster the identity authorizes. |
| **Transport** | Sealed multiplayer messaging | Pluggable backend (cloud/LAN/loopback/offgrid). Presence, chat, direct-message minimum. Mode-level replication over this. |
| **AgentBridge** | Reach any god from any mode | Persona-aware; OG-routed or direct-BYOK; memory contract via Mnemosyne. |
| **CanonCatalog** | Universe/Book/Chapter/Scene registry | Local-first with Canon API hydration. Bundled catalog guaranteed at install. |
| **CutscenePlayer** | Out-of-engine content injection | Video (AVPlayer), comic, Ren'Py-style dialogue, skeletal 2D animation, future AI-gen. |
| **Wallet** | Shell balance + tithe accounting | 7% compiled via TitheMath. Server-authoritative; client renders. |
| **LibraryHub** | Home screen + persistent state visualization | Reads from CanonCatalog + Satchel + TrophyCase + Kleos + chosen cause. |
| **Provenance** | Signing and verification | Verifies mode, book, scene, asset signatures. Refuses unsigned canonical content. |
| **Mentor** | Current-mentor context | Resolves which god is the active mentor for the current scene. Routes mentor dialogue. |
| **Save** | Persistent state | Local-first, schema-versioned, LWW merge-capable, cloud sync opt-in. |
| **I18n** | Localization | UI strings per language; source-text quotes never translated by this service (see Article 11, §11.3). |
| **Accessibility** | Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation | Mode HUDs respect accessibility settings; shell enforces. |
| **EventBus** | Cross-service pub/sub | In-process; monotonic sequence number; causality chain. Modes may publish and subscribe. |
| **Log** | Structured logging | JSON Lines on disk; opt-in streaming; AI-agent-readable. |
| **RngService** | Deterministic randomness | Named streams, seeded per session; replay-safe. All randomness routes here. |
| **InputBindings** | Input abstraction | Action-name → physical input; mode declares its action names; shell binds. |

### §6.2 Service guarantees

Every kernel service guarantees:

1. **Presence.** The service is always available to a loaded mode. A mode never has to check "is AuthSession present?" — it always is.
2. **Contract stability.** A service's contract may evolve (forward-compatibly) but may not break modes compiled against prior contract versions. See Article 19.
3. **Thread safety per documented contract.** Services document which operations are game-thread-only and which are safe off-thread.
4. **Observability.** Every service emits structured logs under its own category.

### §6.3 Service boundaries

The shell kernel is the only layer that may:

- Hold user credentials. Modes never touch credentials.
- Open network connections to Olympus-Grid services. Modes reach the network only through Transport or AgentBridge.
- Write to persistent save storage. Modes write to Save through a declared schema slice.
- Render cutscenes. Modes request a cutscene; the shell plays it.
- Route tithe accounting. Modes emit billable events; Wallet accounts.

A mode that attempts to bypass these boundaries is rejected at load time by Provenance.

### §6.4 Shell versioning

The shell has its own semver line. Mode manifests declare minimum shell version. Shell forward-compatibility is governed by Article 19.

### Promises

- The services in §6.1 are the kernel surface. Modes may rely on them.
- No kernel service is aware of any specific mode.
- Credentials, network I/O, persistent writes, cutscene rendering, and tithe routing are kernel privileges, not mode privileges.
- Breaking a kernel contract is an amendment-level event.

---

## Article 7 — The Mode System

A mode is an app that runs on the Omens shell. A book reader, a chess game, an ARPG, a flight sim, a text adventure, a language tutor — each is a mode. Modes plug into the shell through a declarative manifest and a stable code interface.

This is the architectural keystone of the OS framing. Everything in Part II exists to serve mode plug-in.

### §7.1 Mode categories

Modes are classified by shape. The initial taxonomy:

| Category | Shape | Examples |
|---|---|---|
| **Reader** | Paginated text with interactive annotation | Book reader, annotated classics, source-text browser |
| **Dialogic** | Choice-driven narrative; Ren'Py-style or Twine-style | Text adventure, interactive fiction, mentor conversations |
| **Turn-based** | Discrete moves; players and/or AI opponents | Chess, Go, D&D-style card RPG, tactics |
| **Real-time 3D** | Continuous simulation in 3D space | ARPG, flight sim, platformer, Zelda-style action |
| **Tutor** | Structured learning sequence | Greek lessons, memorization games, reading-level adaptation |
| **Social** | Asymmetric or symmetric multiplayer | Shared library visiting, co-reading, chat-forward modes |
| **Creative** | Authoring environments | Scene builder, world builder (Atlas-powered), book writer |
| **Mixed** | Combines categories | A mode where a chess game interrupts an ARPG scene |

Categories are documentation, not hard enforcement — a mode may blend categories.

### §7.2 Mode manifest schema

Every mode ships with a `manifest.json` at its root:

```json
{
  "mode_id": "book-reader",
  "display_name": "Book Reader",
  "category": "Reader",
  "version": "1.0.0",
  "minimum_shell_version": "2.0.0",
  "entry_scene": "res://modes/book-reader/main.tscn",
  "control_scheme": "touch_tap+swipe",
  "camera": "flat_ui",
  "hud": "book_reader_hud",
  "services_required": ["CanonCatalog", "AgentBridge", "Save", "I18n", "Accessibility"],
  "services_optional": ["Apollo", "Mnemosyne"],
  "mentor_mode": "margin_whisperer",
  "content_source": "canon://book/*",
  "multiplayer": {
    "shape": "co-reading",
    "max_participants": 4,
    "replication": "cursor_sync+chat"
  },
  "age_minimum": 6,
  "age_maximum": null,
  "signing": {
    "signer": "steward:@alchemisthomer",
    "signature": "ed25519:..."
  }
}
```

The schema is defined in `content/schema/mode.schema.json` (to be authored in v2 Stage 0). The shell validates every mode against the schema at load time and refuses non-conforming bundles.

### §7.3 Mode bundle layout

A mode is a directory under `content/modes/<mode_id>/`:

```
content/modes/book-reader/
├── manifest.json                 — the mode manifest
├── scenes/*.tscn                 — mode-specific scenes
├── scripts/*.cs                  — mode-specific logic (canonical modes only)
├── scripts/*.gd                  — mode-specific GDScript (user-authored modes; see §7.8)
├── assets/                       — mode-specific art and audio
├── content/                      — mode-specific authored data (JSON)
└── README.md                     — mode's own documentation
```

### §7.4 Loading contract

When the player triggers a mode (by walking into a book portal, tapping a mode card, deep-linking from a push notification):

1. Shell resolves the mode by `mode_id`.
2. Shell verifies the mode signature (Provenance).
3. Shell loads the mode bundle (local or remote-fetched).
4. Shell validates manifest against schema.
5. Shell checks `services_required` against kernel availability.
6. Shell checks `age_minimum` against the Reader's declared age.
7. Shell transitions to `entry_scene` with a `ModeContext` object providing handles to all required services.
8. Mode runs.
9. On mode exit, shell returns the Reader to the Library Hub (or to the mode's declared exit scene).

### §7.5 Shell → mode interface

The mode receives a `ModeContext` at entry:

```csharp
public interface IModeContext
{
    IAuthSession Auth { get; }
    ITransport Transport { get; }
    IAgentBridge Agents { get; }
    ICanonCatalog Canon { get; }
    IWallet Wallet { get; }
    ICutscenePlayer Cutscenes { get; }
    ISave Save { get; }
    II18n I18n { get; }
    IAccessibility Accessibility { get; }
    IEventBus Events { get; }
    ILog Log { get; }
    IRngService Rng { get; }
    IInputBindings Input { get; }

    ModeManifest Manifest { get; }
    SceneSpec? SceneSpec { get; }   // the canon scene the mode is entering, if any
    PartySpec Party { get; }         // the Readers in this session
    void RequestExit(ModeExitReason reason);
}
```

Modes never resolve services through global singletons; they always go through the `ModeContext` they received. This makes modes testable in isolation and swappable.

### §7.6 Mode → shell interface

Modes publish events on the shared `EventBus` that the shell subscribes to:

- `ModeLoaded(mode_id)`
- `SceneEntered(scene_id)`
- `TrophyAcquired(item_instance)`
- `BillableEventFired(event_type, units)` — routes to Wallet
- `MentorInvoked(god_id, prompt)` — routes to AgentBridge
- `CutsceneRequested(cutscene_id)` — routes to CutscenePlayer
- `ModeExitRequested(reason)` — routes to shell's mode-exit flow

### §7.7 Multiplayer declaration

Every mode manifest declares its MP contract in the `multiplayer` block (§7.2 example). The shape enumeration:

- `solo` — no MP
- `shared-session` — multiple Readers in the same scene, state shared
- `competitive` — multiple Readers with opposing goals
- `co-op` — multiple Readers with shared goals
- `co-reading` — multiple Readers consuming the same content, light interaction
- `turn-based` — discrete moves, turn ownership
- `asynchronous` — moves queued, not real-time

The shell's Transport primitive supports all shapes; the mode implements its own replication contract against Transport. See Article 14.

### §7.8 iOS constraints on mode code

iOS does not allow runtime loading of executable code. This constrains how user-authored modes work:

- **Canonical modes** (shipped by the Steward, bundled with the app) may contain compiled C# scripts. They are part of the app's binary.
- **User-authored modes** (post-v3.x) may contain only *data* and *GDScript*. GDScript is interpreted by the Godot runtime at load time and is considered data by Apple's policy (same precedent as Roblox's Luau). Compiled C# in a user-authored mode is rejected at load time.
- **Mode behavior trees** — a declarative mini-language (`.btree` JSON) provides constrained logic without Turing-complete execution. Mode makers who want even stricter sandboxing (e.g., kid contributors) author modes entirely in behavior-tree + data, no scripts.

This article's §7.8 is the single most-studied constraint area in Stage 0 R&D.

### §7.9 Mode distribution

Modes may be distributed three ways:

1. **Bundled** — ships with the app's `.ipa`. Available offline from first launch.
2. **Canonical downloadable** — fetched from the Canon API. Signed by the Steward. Cached locally after first fetch.
3. **User-authored** — authored in OMENS Studio (post-v1.x), signed by the author's Olympus-Grid identity, discovered through the mode marketplace.

### §7.10 Mode signing (see also Article 16)

Every mode bundle carries an Ed25519 signature over its manifest and contents. The shell verifies the signature at load time. Signer categories:

- **Canonical:** signed by `steward:@alchemisthomer` key.
- **Guild-approved:** signed by a Guild maintainer key, with a counter-signature from `steward:guild-curation`.
- **User-authored:** signed by the author's Olympus-Grid identity key.

An unsigned mode never loads.

### Promises

- Modes are declarative bundles with a schema-validated manifest.
- The shell knows nothing about mode specifics; modes know nothing about shell internals.
- Modes reach the kernel only through the `ModeContext` they receive at load.
- iOS code-loading constraints are respected; GDScript + data is the user-authored contract.
- Every mode is signed; unsigned modes do not load.
- Modes declare their multiplayer shape; the shell provides transport; modes own their replication.

---

## Article 8 — The Transport Primitive

Multiplayer is a day-one shell commitment, not a retrofit. The shell provides a messaging primitive from the first install. Every mode is MP-aware from inception.

### §8.1 The base transport

The base transport is a **cosmos-logos-sealed WebSocket** connecting the client to the current cluster (or peer, in LAN mode). Every message carries:

- `sealed_envelope` — the message body, sealed to the recipient's Ed25519 key via cosmos-logos v2 nested envelope
- `channel` — the routing channel (see §8.3)
- `sender_identity` — the sender's Olympus-Grid identity sub (cryptographically bound)
- `seq` — monotonic sequence number
- `cause_seq` — optional causal predecessor (Article 23 of the Foundation spec)
- `timestamp_ms` — issuance time (anti-replay window: 5 minutes)

### §8.2 Pluggable backends

Transport is backend-agnostic. The shell's `ITransport` interface is implemented by four (initially) backends:

| Backend | Use case | Discovery |
|---|---|---|
| **CloudTransport** | Standard online play. WebSocket to cluster. | Via ClusterRegistry. |
| **LANTransport** | Local-network play (same house, same school). | mDNS / Bonjour discovery. |
| **LoopbackTransport** | Same-device demo and testing. Two local Reader sessions. | Direct in-process. |
| **OffgridTransport** | Offgrid appliance, BLE/WiFi-Direct, no internet. | Future; architecturally reserved. |

A mode never knows which backend is active. The transport provides the same interface: send a message, subscribe to a channel, broadcast presence.

### §8.3 Channel structure

Messages route through named channels. Standard channels:

- `lobby/{identity_sub}` — personal lobby for a specific Reader (direct messages land here)
- `library/{identity_sub}` — the Reader's library when visited by others
- `mode/{mode_id}/{session_id}` — a specific mode session
- `presence/global` — global presence broadcast (opt-in, for social features)
- `canon/{book_slug}/{chapter_slug}` — book-level social (annotations, co-reading)

Modes may declare additional channels via `multiplayer.channels[]` in their manifest.

### §8.4 Presence and chat as the minimum

At day one, Transport supports:

- **Presence broadcast.** "Reader X entered Library." "Reader X opened book Y." Opt-in per the Reader's privacy settings.
- **Direct message.** Text messages between Readers. Mentor-moderated for under-13 Readers.
- **Mode-session broadcast.** All participants in a mode session receive mode-level messages.

Real-time state replication (character position, animation state, loot generation) is a **mode-level** concern, implemented by each mode on top of Transport. The shell does not generalize this.

### §8.5 Stateless cluster rehydration

A core architectural invariant: **clusters are stateless with respect to the Reader's session state.** If cluster A goes down, cluster B can rehydrate the Reader's session from Olympus-Grid persistence (Mnemosyne + Save + Plutus) without loss. The player's choice of cluster is a realm selection, not an identity lock.

This invariant drives several specific requirements:

- Mnemosyne stores conversation state addressed by Reader identity, not by cluster.
- Save state is persisted to Olympus-Grid when sync is enabled.
- Transport sessions are resumable; a reconnect to a different cluster picks up from the last acknowledged sequence number.
- No cluster-local state may become load-bearing for Reader progression.

### §8.6 Encryption and privacy

Every message on Transport is sealed via cosmos-logos v2. Intermediate hops (Ares, Hermes, cluster routers) see routing metadata (channel, sender, timestamp) but not message content. End-to-end for message bodies; metadata is cluster-visible for routing.

Group messages (mode sessions with multiple participants) use ephemeral session keys distributed via cosmos-logos handshakes at session join.

### §8.7 Chat moderation for minors

Direct chat between Readers where one participant is under 13 is subject to moderation:

- Automated content classifier scan (Anthropic Claude / Perspective / equivalent).
- Hold-and-release pattern for flagged messages pending adult review.
- Reporting mechanism accessible from any chat surface.
- Parental dashboard with per-Reader chat visibility (opt-in by the under-13 Reader's parent).

Details in Article 17.

### Promises

- Transport is a day-one shell service. MP is not an afterthought.
- Transport is pluggable; cloud, LAN, loopback, offgrid all implement the same interface.
- Presence + direct message + mode-session broadcast is the minimum surface.
- Mode-level replication lives in modes, not in the shell.
- Clusters are stateless for Reader session state; rehydration is always possible.
- All message bodies are sealed; metadata is routing-only.
- Under-13 chat is moderated.

---

## Article 9 — The Agent Bridge

The pantheon is reachable from every mode through one interface. Routing (Olympus-Grid vs direct-provider BYOK) is a shell concern; modes see only the god and get the god's voice back.

### §9.1 The interface

```csharp
public interface IAgentBridge
{
    IAgentClient Resolve(string god_id);                    // "athena", "apollo", "atlas", ...
    IAgentClient ResolveMentor(SceneContext context);        // the active mentor for this scene
    Task<Provenance> GetLastProvenanceAsync(CancellationToken ct);
}

public interface IAgentClient
{
    string GodId { get; }
    AgentPersona Persona { get; }

    IAsyncEnumerable<string> StreamAsync(AgentRequest request, CancellationToken ct);
    Task<AgentResponse> AskAsync(AgentRequest request, CancellationToken ct);
    Task<AudioStream> SpeakAsync(TtsRequest request, CancellationToken ct);  // Apollo only
}
```

### §9.2 Routing

Each `IAgentClient` is instantiated by the shell with one of two routing backends:

- **OlympusGridAgentClient** — routes via Ares → Hermes → Athena (or the corresponding god). Sealed cosmos-logos envelope. Billable event emits to Plutus. Memory via Mnemosyne.
- **DirectProviderAgentClient** — calls the provider directly using the user's BYOK (OpenAI, Anthropic, Grok, Gemini, Ollama, ElevenLabs, XTTS). Sealed-at-rest BYOK via cosmos-logos v2. No OG hop.

The Reader chooses per-service in Sovereign AI settings (Article 15, §15.4). Modes do not know which routing is active; they receive the same interface.

### §9.3 The Mnemosyne contract (memory)

When OG-routed, mentor conversations are persisted to Mnemosyne, addressed by `(reader_identity_sub, god_id)`. The mentor's next turn with the same Reader has the prior conversation as context. This is how the pantheon knows the player.

When direct-BYOK-routed, memory is local-only unless the Reader opts in to OG sync. Local memory uses the same conversation schema as Mnemosyne; sync is a mechanical operation.

### §9.4 Persona envelope

The god's **persona** travels with every request. The god's system prompt is injected by the shell at the boundary, not by the mode. A mode that calls Athena cannot modify Athena's voice; it can only provide a prompt and context.

Persona manifests are versioned (Article 4, §4.2). The shell always loads the current canonical version from the god's cosmos-logos.json endpoint (with local fallback for offline).

### §9.5 Provenance

Every agent response carries a provenance block:

```
{
  "god_id": "athena",
  "provider": "anthropic",          // underlying LLM provider
  "model": "claude-sonnet-4-6",
  "byok_used": false,
  "location_class": "managed-cloud",
  "tithed": true,
  "infrastructure_only": false,
  "turn_correlation_id": "...",
  "turn_duration_ms": 1234,
  "tokens_in": 42,
  "tokens_out": 128
}
```

Provenance is surfaced in the UI as the "Powered by" chip (introduced in v1 EOS-5.4). Attribution mismatches (client sent provider X, server returned provider Y) render a red chip and emit `sovereign.attribution.mismatch`.

### §9.6 Tithe attribution

- **OG-routed** calls route 7% of per-turn cost to the Reader's chosen cause via Plutus. `tithed: true`.
- **Direct-BYOK** calls bypass the tithe (the user paid the provider directly). `tithed: false, infrastructure_only: true`.

The tithe is architectural, not moral. A Reader using BYOK is not "avoiding" the tithe; they are supporting the system through infrastructure costs (cluster, Mnemosyne, pantheon operation) and paying their provider separately.

### §9.7 Local LLM support

A direct-BYOK endpoint may point at `http://localhost:11434` (Ollama) or a Tailscale-reachable home server. This is the sovereignty endgame: the pantheon running entirely on the player's own hardware.

The AgentBridge supports local LLM endpoints as first-class. Latency, context windows, and quality are the player's choice; the shell just talks to whatever endpoint the Reader configured.

### §9.8 Privacy of AI interactions

- The raw BYOK key is never logged. Only `byok_present: bool` appears in logs.
- Message bodies to AI providers are not telemetered to Omens. The shell knows the message happened; it does not know what was said.
- Mentor conversations persisted to Mnemosyne are encrypted at rest per-Reader; the Steward does not have access to Reader-specific mentor transcripts without explicit Reader consent.

### Promises

- Every god is reachable from every mode through one interface.
- Routing is shell-chosen based on Reader settings; modes are routing-agnostic.
- The pantheon knows the player via Mnemosyne.
- Persona is shell-enforced; modes cannot modify a god's voice.
- Provenance is surfaced to the player; attribution mismatches are visible.
- BYOK bypasses tithe; OG-routed tithes.
- Local LLMs are first-class.
- Raw BYOK keys are never logged.

---

## Article 10 — The Cutscene Architecture

The wow moment lives outside the Godot rendering engine. Omens's existential hook — the thing that makes a twelve-year-old lean forward in the first 90 seconds — is a cutscene, not gameplay. The architecture makes any-form-of-cutscene possible.

### §10.1 Why out-of-engine

Three reasons:

1. **Fidelity ceiling.** Godot's rendering is good; the atmosphere the preamble demands (painterly, impressionist, operatic, Journey-meets-Dark-Souls) is not where Godot excels. Pre-rendered video exceeds engine rendering, hands down.
2. **Iteration independence.** Cutscenes can be authored, revised, A/B tested, localized, and upgraded without a shell rebuild. They are content, not code.
3. **Platform fluency.** iOS AVPlayer with hardware video decode is a solved problem. Native 60fps + hardware-accelerated subtitle rendering + color-accurate HDR delivery are available via the OS, not via Godot.

### §10.2 The manifest

A cutscene is a JSON manifest under `content/cutscenes/<id>.json`:

```json
{
  "cutscene_id": "opening-invocation",
  "display_name": "Opening Invocation",
  "renderer": "video",
  "sources": [
    { "quality": "1080p60", "codec": "hevc", "path": "assets/cutscenes/opening/opening_1080p60.mp4" },
    { "quality": "720p30",  "codec": "h264", "path": "assets/cutscenes/opening/opening_720p30.mp4" }
  ],
  "subtitles": {
    "en": "assets/cutscenes/opening/subs_en.vtt",
    "grc": "assets/cutscenes/opening/subs_grc.vtt"
  },
  "audio_tracks": {
    "en": "assets/cutscenes/opening/audio_en.m4a",
    "grc": "assets/cutscenes/opening/audio_grc.m4a"
  },
  "default_language": "en",
  "duration_ms": 90000,
  "skip_policy": "always_allowed",
  "on_complete": { "action": "load_scene", "scene": "res://scenes/library_hub.tscn" },
  "triggers": ["first_launch", "library_entry"],
  "signing": {
    "signer": "steward:@alchemisthomer",
    "signature": "ed25519:..."
  }
}
```

### §10.3 The renderer interface

Cutscenes are rendered by a renderer the shell selects based on `renderer` in the manifest:

| Renderer | Content | Platform surface |
|---|---|---|
| `video` | mp4/HEVC, mp4/h264 | iOS AVPlayer, macOS AVPlayer, Android MediaPlayer, Godot VideoStreamPlayer on web |
| `comic` | Sequence of PNG/JPG images with per-page timing + optional narration | Godot CanvasLayer with transition animations (matches the 23-page intro storyboard pattern) |
| `renpy` | Dialogue + character sprites + choice branching | Godot scene; Ren'Py pattern reimplemented in-engine |
| `animated-2d` | Spine / DragonBones skeletal animation + voice track | Spine Godot runtime |
| `ai-generated` | Prompt-to-video at runtime (reserved; not implemented at v2.0) | Future |

Adding a renderer is an architectural event, not an amendment event — renderers are shell-internal; new ones ship with new shell versions.

### §10.4 Hook recipes (when cutscenes fire)

Cutscenes are the vehicle for the system's wow moments. The recipe table:

| Moment | Cutscene | Firing condition |
|---|---|---|
| **The brand hook** | Opening Invocation | First app launch, before Library Hub |
| **The first book** | Entering the First Portal | First time the Reader walks into any book portal |
| **The first trophy** | A Shelf Is Named | First time a trophy mounts to the wall |
| **The cross-pollination reveal** | The Satchel Opens | First time an item from one book is usable in another (Medusa's head in the Cyclops cave, etc.) |
| **The mentor-knows-your-name** | Athena Recognizes | First mentor turn where Mnemosyne has deep enough context for the mentor to reference prior conversation specifically |
| **The kleos moment** | Your Chapter Was Read | First time a Reader-authored contribution (after v3.x) is played by another Reader |
| **The tithe-made-visible** | What Your Shells Did | Annual recap cutscene showing the dollars routed to the Reader's cause that year |

Hook recipes are curated by the Steward. Modes may propose new hook moments but cutscene production is centralized for brand coherence.

### §10.5 Skip, subtitle, language, accessibility

Every cutscene supports:

- **Skip.** Default policy: always allowed. Some cutscenes (first-launch brand hook, first-kleos) may be `on_second_play_only` — played in full the first time, skippable thereafter.
- **Subtitles.** Always available. Loaded from `subtitles[language]`.
- **Audio language switching.** If multiple audio tracks are present, Reader picks.
- **Accessibility overlays.** Dyslexia font for subtitles, large-text mode, screen-reader narration as alternative to audio, pause-on-gesture.

### §10.6 The iOS AVPlayer bridge

The shell's `CutscenePlayer` service, when rendering a `video` cutscene on iOS, bridges to native AVPlayer:

```swift
// In OlympusIosBridge.swift
@_cdecl("omens_cutscene_play_video")
public func omens_cutscene_play_video(
    _ url: UnsafePointer<CChar>,
    _ subtitle_url: UnsafePointer<CChar>,
    _ skip_policy: Int32,
    _ on_complete_token: Int64
) -> Int32 {
    // Full-screen AVPlayerViewController over the Godot host view.
    // Subtitle overlay via AVPlayerItemLegibleOutput + Godot-rendered track.
    // On completion, dispatch token back to Godot.
}
```

Godot renders subtitle overlay on top of AVPlayer's video layer. On skip or completion, control returns to Godot and the shell proceeds to `on_complete.action`.

### §10.7 Steward handoff

Per the Steward's directive, cutscene *production* (what the opening cinematic depicts, what voice-over says, what music plays) is the Steward's domain. The shell's job is the architecture — the renderer, the bridge, the manifest, the hook recipes. The Steward drops finished cinematics into `assets/cutscenes/<id>/` and references them from the manifest; the shell plays them.

### Promises

- Cutscenes are out-of-engine by architecture; renderers are swappable; the shell provides the pipeline.
- The `video` renderer is first-class on iOS via native AVPlayer bridge.
- Every cutscene is skip-aware, subtitle-aware, language-aware, accessibility-aware.
- Hook moments are curated (§10.4); cutscene production is the Steward's domain.
- Every cutscene is signed and verified at play time.
- The architecture supports fallback to lower-quality renderers for underpowered devices.

---

## Article 11 — The Canon

The canon is the content trunk. Universe → Book → Chapter → Scene. One thousand thirty-eight scenes shipped in v1's authoring work; the structure survives into v2 intact.

### §11.1 The four levels

- **Universe** — a canonical narrative world hosting one or more books. Pantheon, rendering style, UI palette, ambient music key, view kind. ("The Homeric Cycle," "Arthurian Britain," "Vedic Bharat," "The Crucible.")
- **Book** — one published work within a universe. Title, author, era, setting, hero list, mentor, approved translations, chapter list, map asset, unlock cost, age rating. (*Odyssey*, *Aeneid*, *Le Morte d'Arthur*, *Mahabharata*, *The Crucible*.)
- **Chapter** — a playable region. Title, act, location, map position, scene list, muse prompt context, lock state. (Odyssey Book 9 "The Cyclops," Aeneid Book 2 "Escape from Troy.")
- **Scene** — the playable leaf. Hero required, mentor present, setting, muse prompt, objectives, NPCs present, source-text quotes, age minimum. Each scene is forged at runtime by the muse pipeline, or short-circuited to a hand-authored Godot scene.

### §11.2 Source-text fidelity (immutable, Article 1 §1.1.4)

Every quoted line comes from an approved public-domain translation. No LLM freestyles source text under attribution. The content layer enforces: a scene's `source_text_quotes[]` entries must resolve to attributed entries in `assets/source_texts/MANIFEST.md`.

### §11.3 Approved translations

The canonical list is maintained in `assets/source_texts/MANIFEST.md`. Additions require Scholar review. Modern translations under copyright stay in "License pending" status until rights are explicit. The engine refuses to quote from non-approved translations.

### §11.4 Age-rating

Every scene declares `minimum_age`. The shell's `CanonCatalog` filters by the Reader's declared age (or the parental-dashboard-set age for minors). An age-locked scene is invisible; a Reader does not know what they are not shown.

### §11.5 Cross-book pollination (the soul of the game)

Items in `content/items/*.json` declare `cross_book_uses[]`:

```json
{
  "id": "medusa-head",
  "name": "Medusa's Head",
  "kind": "trophy",
  "book_origin": "aeneid",
  "cross_book_uses": [
    { "book": "odyssey", "scene": "cyclops-cave", "interaction": "petrify", "target": "polyphemos" }
  ]
}
```

The Reader's satchel is cross-book (Article 3, §3.4). When the Reader possesses Odysseus in the Cyclops cave while carrying Medusa's head, the scene offers the petrify interaction. This is how a book played today changes how a book played tomorrow is playable. It is the compounding mechanic of the canon.

### §11.6 Canonical vs user-authored

Canonical books are authored by the Steward and Scholar-reviewed (Scribe track with scholar co-sign for source-text decisions). User-authored books (post-v1.x via OMENS Studio Web) go through Guild review before entering the canon; otherwise they remain in the author's personal canon, visible only to themselves and explicitly shared friends.

### §11.7 The muse pipeline

Per the canon-engine whitepaper (unchanged from v1):

```
Scene selected → Mnemosyne (StoryManifest) → Atlas (3D world) → Apollo (soundtrack + narration) → Athena (mentor present) → player walks the world
```

The muse pipeline forges the leaf — the playable scene — at runtime. Each scene is freshly generated per play. Mode category determines which pipeline stage is dominant:

- `Real-time 3D` mode → Atlas is dominant; world generation is the central event.
- `Reader` mode → Apollo is dominant; narration is central.
- `Dialogic` mode → Athena / the mentor is dominant; conversation is central.
- `Turn-based` mode → Chronos may be dominant; board state and turn ownership.

### §11.8 Canonical scene short-circuit

A scene may declare `canonical_scene_path` pointing at a hand-authored Godot `.tscn`. When set, the muse pipeline is bypassed; the shell transitions to the authored scene. Used for first-experience scenes (beach awakening, Aeneid Troy opening, Arthur pulls the sword) that are tuned by hand.

### Promises

- The four-level hierarchy is permanent.
- Source-text fidelity is immutable (Article 1).
- Age-rating is enforced at the catalog layer; under-age Readers do not see over-age content.
- Cross-book pollination is first-class via `cross_book_uses[]` on items.
- User-authored canon exists but does not join the canonical index without Guild review.
- The muse pipeline is per-mode-category; not every scene is 3D.

---

# PART III — ECONOMY & SOCIAL CONTRACT

## Article 12 — Shells, Tithe, and Plutus

The shell is the OS; shells (🐚) are its credit. Every AI turn, every content unlock, every cosmetic, every mode purchase runs through the wallet. Seven percent of every real-money transaction routes to the Reader's chosen cause, forever.

### §12.1 Shells

Shells are the in-game currency. One turn with Athena debits one shell. Loot generation debits a configurable amount. Unlocking a DLC book debits ninety-nine. Shells are earned through:

- Signup grant (initial free shells).
- Subscription tier monthly refill (Beachcomber / Tide / Reef / Abyss).
- Promo codes.
- Completing chapters (first-time bonus per chapter).
- Earning trophies.
- Parent-authored book payout (post-v3.x).

### §12.2 The tithe (immutable, Article 1 §1.1.2)

```csharp
public const long RatioPpm = 70_000L;    // 7.0000%
```

Seven percent of every real-money transaction (dollar-denominated, Apple/Google IAP or Stripe) routes to the Reader's chosen cause via Plutus. The math uses banker's rounding on the cent boundary with a leftover-ppm accumulator to close sub-cent drift across transactions. Three canonical test cases pin the semantics:

- `Split(50)` → `(titheCents: 4, retainedCents: 46, fractionalRemainderPpm: -500_000)`
- `Split(150)` → `(10, 140, +500_000)`
- `Split(99)` → `(7, 92, -70_000)`

The accumulator sign is intentional: positive = underpaid (future tx pays catch-up); negative = prepaid (future tx pays less until reconciled). The three pin tests exist to prevent an implementer from "fixing" the negative as a sign bug.

### §12.3 The Cosmic 7 causes

The Reader chooses one of seven causes at onboarding:

- **Oceans** 🌊
- **Water** 💧
- **Food** 🍎
- **Healthcare** 🏥
- **Shelter** 🏠
- **Education** 📚
- **AI for Those in Need** 🤝

Each cause maps to one or more verified charities in the Plutus charity registry. The Reader may change their cause; changes apply forward, not retroactively. Causes are brand-canonical; changes to the seven causes are amendment-level events requiring Steward sign-off.

### §12.4 BYOK bypasses tithe

When the Reader uses direct-provider BYOK (Article 9, §9.6), the tithe does not apply — the Reader paid the provider directly; Plutus was not in the loop; no dollar flow is in the tithe's scope. Attribution events emit `tithed: false, infrastructure_only: true`.

This is not a tithe-avoidance mechanism. BYOK Readers support Omens through infrastructure (cluster, Mnemosyne, shell operation) and their chosen provider separately.

### §12.5 Subscription tiers

Monthly tiers mirror TurtleShell's pattern (REVENUE_DELTAS):

| Tier | Monthly | Monthly 🐚 refill |
|---|---|---|
| **Free** | — | signup grant only; no monthly refill |
| **Beachcomber** | $4.99 | 1,500 |
| **Tide** | $14.99 | 5,000 |
| **Reef** | $29.99 | 15,000 |
| **Abyss** | $99.99 | unlimited |

Pricing is illustrative; final tier values may adjust with Apple/Google policy and real spend observation. The tier count and the tier-naming (sea-themed) are brand-canonical.

### §12.6 Plutus is the wallet of record

- Shell balance is server-authoritative. The client renders the server's snapshot.
- Billable events emit to Plutus via `/v1/ingest` or equivalent cosmos-logos-sealed endpoint.
- The client gates spend on cached quota; the server enforces on debit.
- Discrepancies resolve in favor of the server.

### §12.7 Receipts and transparency

Every purchase surfaces a receipt showing the tithe:

```
Beachcomber subscription          $4.99
    Charity routing  (7%)        $0.35  → Education
    Apple platform (30%)         $1.50
    Olympus-Grid infrastructure  $3.14
```

Receipts are stored permanently per-Reader and queryable from the Settings → Wallet → History surface.

### Promises

- Shells are the OS credit.
- The 7% tithe is immutable (Article 1) and routes to the Reader's chosen Cosmic 7 cause before any other party sees the money.
- `TitheMath` is the single source of truth client-side; Plutus mirrors server-side.
- BYOK bypasses tithe; OG-routed tithes.
- Subscription tiers are brand-canonical (sea-themed, seven causes).
- Plutus is server-authoritative; client renders.
- Receipts are transparent.

---

## Article 13 — Kleos

Kleos (κλέος) is the Greek word for the fame that propagates by being remembered for acts of consequence. In Omens, kleos is the creator economy and the social contract between Omens and its contributors.

### §13.1 The creator pool

Every real-money transaction splits, after platform tax and tithe:

- **7% tithe** (Article 12)
- **Platform tax** (Apple 15-30%, Google 15-30%)
- **40% creator royalty pool** (Fortnite-parallel)
- **Remainder to Olympus-Grid infrastructure**

The creator pool is distributed to contributors whose work is used in the Reader's session. See §13.3.

### §13.2 Contributor tracks (from `THE_GUILD.md`)

Each of the eight Guild tiers (Article 5, §5.3) is eligible for the creator pool with role-specific weighting defaults:

- **Scribe** (book / scene authorship) — primary
- **Artist** (3D models, textures, UI) — primary
- **Composer / Sound** — primary
- **Voice Artist** — primary
- **Translator** — enables content; shares in weighted attribution
- **Engineer** (community contributions) — shares when the engine feature used is community-contributed
- **Mentor steward** (community god personas) — shares on persona-driven turns
- **Mode maker** (post-v3.x) — primary on mode-played sessions

### §13.3 Attribution

Every play session is decomposed into attribution events: which book, which chapter, which scene, which hero, which mentor, which items, which assets rendered, which audio played, which mode loaded. Each event points back to one or more contributors via the content file's `credits[]` field:

```json
"credits": [
  { "contributor": "@alchemisthomer", "role": "scribe", "share": 0.50 },
  { "contributor": "@artist1", "role": "artist", "share": 0.30 },
  { "contributor": "@composer1", "role": "composer", "share": 0.20 }
]
```

Shares per contribution must sum to ≤1.0 and are validated at CI.

### §13.4 Royalty computation

Monthly, Plutus processes the attribution ledger and computes per-contributor earnings. Payouts trigger at $50 threshold. Payment methods include ACH (US), SEPA (EU), Wise / PayPal (international), or shell-credit retention at the contributor's option.

### §13.5 Kid-contributor protections

Contributors under 13 require parent co-sign on first contribution. Royalties for under-13 contributors route to a parent-controlled trust account; the kid is named in credits publicly but payment lands in trust. Payment accumulates until age of majority in the contributor's jurisdiction, at which point the funds release to the contributor.

### §13.6 The kleos board

Public leaderboard of contributions with three views:

- **Most-played** — pure engagement
- **Most-tithed** — total tithe dollars routed through experiences this contributor enabled
- **Most-multiplicative** — contributions used as primitives by other contributions (a translator whose Pope translation underlies 47 books ranks highly)

The multiplicative view is the kleos view — it measures contributions by whether they compound, not merely accumulate. This is the explicit kleos test from the preamble and manifesto.

### §13.7 The tithe-before-payout invariant

The 7% tithe applies at the *transaction* level, not the *payout* level. Contributors receive their 40% royalty share without needing to "donate from their share" — the tithe was taken before any party received the money. A contributor is paid fully; the tithe is already compiled into the economy upstream of their earnings.

### Promises

- The creator pool is 40% of post-tax-post-tithe.
- Attribution is per-content-file via `credits[]`.
- Kid-contributor royalties into parent-controlled trust until age of majority.
- Kleos board has three views, emphasizing multiplicative impact.
- The tithe applies at the transaction level; contributors are paid full share.

---

## Article 14 — Multiplayer as First-Class

Multiplayer is a day-one shell commitment. This article establishes the framing; Article 8 provides the Transport primitive; Article 7 §7.7 defines mode-level MP contracts.

### §14.1 The commitment

Every mode manifest declares its multiplayer shape (Article 7, §7.7). Even solo modes declare `"shape": "solo"`. The shell presumes MP-awareness from inception. Retrofit later is forbidden by this constitution — if a feature is not MP-aware at authorship, the shell rejects the mode at validation.

### §14.2 The minimum day-one surface

- **Presence** — Reader X is in Library Y; Reader X opened book Z.
- **Direct message** — chat between two Readers.
- **Library visiting** — Reader X visits Reader Y's Library; Y's Library is read-only to X by default, with opt-in collaborative modes later.
- **Mode-session broadcast** — all participants in a mode session receive mode-level messages.

### §14.3 Mode-level replication contracts

Each mode owns its own replication. The shell provides the transport channel; the mode defines the message schema, authority model, and reconciliation strategy. Examples:

- **Chess** — turn-based RPC. Each move is a `MovePayload`; turn ownership is authoritative via sequence number.
- **ARPG co-op** — real-time delta replication. Each client runs its own simulation; a chosen host arbitrates on conflict. Loot generation is host-authoritative.
- **Co-reading** — cursor sync only. Each Reader has their own cursor; cursors are broadcast to session members for presence visualization.
- **Shared Library visit** — presence + chat only; no state mutation across Readers.

### §14.4 Cross-mode visibility

A shell-level social service exposes Reader presence across modes. From Reader X's Library, Reader X may see "Y is in the Odyssey Cyclops cave" or "Z is reading *The Crucible*." This visibility is privacy-gated (Reader privacy settings govern what is broadcast).

### §14.5 Scaling bounds

Each mode declares `multiplayer.max_participants`. The shell enforces. Common values:

- `1` — solo
- `2` — chess, duel, 1-on-1
- `4` — small co-op, co-reading groups
- `8-16` — party scenes, reading circles
- `null` — unbounded (lectures, mass events)

Session management for larger groups uses cluster-side orchestration.

### §14.6 Network resilience

- Session rehydration on cluster failover (Article 8, §8.5).
- Replay from last acknowledged sequence number on reconnect.
- Graceful degradation to solo mode if transport unavailable for N seconds.

### Promises

- Multiplayer is a day-one commitment, enforced by mode manifest validation.
- Presence + direct message + library visit is the minimum surface.
- Modes own their replication contracts on top of shell Transport.
- Cross-mode visibility is privacy-gated and opt-in.
- Max-participants is declarative; the shell enforces.

---

# PART IV — SOVEREIGNTY

## Article 15 — Local-First, Offline, Offgrid

Local-first is the default stance. Online is an enhancement, not a requirement. Omens must work on a Reader's iPhone with no network at all, on a Mac Mini offgrid appliance with LAN peers, and on a plane with the device's local-LLM endpoint doing mentor turns.

### §15.1 The install guarantee

The `.ipa` ships with:

- The shell and all kernel services.
- A minimum canonical catalog: *Odyssey* + *Aeneid* (always). More over time.
- At least three bundled modes (Book Reader, Chess with Athena, one ARPG mode) sufficient to prove the shell's breadth.
- The intro cutscene.
- A bootstrap data layer so no network call is required for first launch.

A Reader on an airplane with no connectivity, no account, no sync — can open the app, watch the intro, open the Odyssey, read a book, play chess with Athena against a local or canned-response fallback. Nothing is locked behind cloud.

### §15.2 Offline mentor behavior

When online, mentors use Olympus-Grid-routed LLMs or Reader-BYOK providers. When offline:

- Mentor responses fall back to a **local LLM endpoint** if configured (Ollama, future on-device model).
- If no local endpoint is configured, mentor becomes a **canned-response scribe** — prewritten lines drawn from the god's corpus, triggered by player input keywords. Quality degrades gracefully; the pantheon never disappears.

### §15.3 Save state

- **Local save** is primary. Every mutation is written to `user://save.json` first.
- **Cloud sync** is opt-in via Olympus-Grid Save service. Last-write-wins merge for v2.0; CRDT merge for v3.0+.
- A Reader with cloud sync disabled still has a fully functional game; no feature requires cloud.

### §15.4 Sovereign AI settings

Per-god routing choice, accessible from Settings → Sovereign AI:

- **Default (Olympus-Grid)** — routes through the pantheon.
- **BYOK direct** — Reader provides provider API key; sealed at rest via cosmos-logos v2; calls the provider directly from the client.
- **Local endpoint** — Reader points at `http://localhost:11434` or a Tailscale-reachable endpoint; calls the local model directly.

Switching routing is instant. Mnemosyne memory is OG-side when OG-routed; local-cached when direct-BYOK; local-only when local-endpoint.

### §15.5 Offgrid mode

The Turtleshell-offgrid appliance (Mac Mini, future custom hardware) bundles:

- The full Omens shell.
- The Olympus-Grid pantheon running locally as Docker containers.
- Local LLM (Ollama with a curated model set).
- LAN multiplayer via LANTransport backend.
- Bluetooth / WiFi-Direct peering for truly offgrid co-op.

In offgrid mode, Omens is fully sovereign. No external network touched. Tithe accumulates to a local ledger and reconciles to the global charity registry on next online sync; until then, the Reader sees their tithe accrual in the local wallet.

### §15.6 Graceful degradation

When connectivity is partial:

- Catalog browsing: last-fetched catalog from local cache.
- Mentor turns: local LLM if configured, else canned.
- MP: LAN-only; cloud sessions suspended.
- Tithe: accrued locally; reconciled on reconnect.

The Reader is never told "please go online." The Reader is told "you are in offgrid mode" with a visible indicator; everything still works.

### Promises

- Omens works fully offline out of the box.
- Sovereign AI settings allow per-god routing between OG, BYOK direct, and local endpoints.
- Offgrid appliance mode is a first-class deployment, not a workaround.
- Tithe accrues offgrid and reconciles on reconnect.
- Graceful degradation is architectural; the Reader is never told to "come back online."

---

## Article 16 — Content Provenance and Signing

Every piece of content Omens loads is signed. Signatures are verifiable against a trust chain rooted at the Steward. Unsigned content does not load.

### §16.1 What is signed

- Mode bundles (Article 7, §7.10)
- Cutscenes (Article 10, §10.2)
- Canonical books (and their chapters and scenes)
- Assets (3D models, textures, audio) when canonical
- Translation files (`assets/source_texts/*.txt`)
- God persona manifests (Article 4, §4.2)
- The constitution itself (this file, when ratified)

### §16.2 The trust chain

Four tiers of signing authority:

- **Steward** (@alchemisthomer) — root authority. Signs the constitution, canonical modes, canonical books, god personas, the charity registry.
- **Guild maintainers** — delegated authorities for subsystems. Sign maintainer-authored content with a Steward counter-signature attestation.
- **Scholar** — delegated authority for source-text decisions. Signs translation additions.
- **User** — Reader's Olympus-Grid identity key, used to sign user-authored modes and personal canon.

Each key is Ed25519. The Steward's public key is burned into the shell's binary at build time; subordinate keys are verifiable against the Steward's attestation.

### §16.3 Verification

At content load time, the shell's `Provenance` service:

1. Parses the signature block.
2. Resolves the signer's public key via the trust chain.
3. Verifies the signature over the content body.
4. Rejects if signature fails or if the signer is not authorized for this content category.

An unsigned mode never loads. A mode signed by a user is marked clearly in UI as user-authored (not canonical). A mode signed by a Guild maintainer but lacking Steward counter-signature is marked as pending curation.

### §16.4 Revocation

A key may be revoked by the signing authority above it. Revocation is propagated through Olympus-Grid's `/v1/provenance/revocations` endpoint. Content signed by a revoked key is refused at load time unless it was signed *before* the revocation (the Steward's signed timeline resolves disputes).

### §16.5 User-authored personal canon

A Reader may author content (books, chapters, scenes, modes) in personal canon without Guild review. This content is signed by the Reader's identity key and is visible only to the Reader and explicitly-shared friends. It does not enter the canonical index unless submitted and approved.

### §16.6 Apple App Store compliance

The signing chain is also the compliance story for Apple's kids-category:

- Canonical content: Steward-reviewed and signed; compliant by construction.
- Guild-approved content: reviewed by Guild curation; counter-signed; compliant.
- Pending / community: visible only to opted-in Readers (parental setting); content safety scan on submission.
- Personal: visible only to self; no App Store compliance surface except the author's parental verification.

### Promises

- Every piece of canonical content is signed.
- Unsigned content does not load.
- The trust chain roots at the Steward.
- Revocation propagates via Olympus-Grid.
- User-authored personal canon is signed by the user's identity key.
- The signing chain doubles as the Apple-category compliance surface.

---

## Article 17 — Privacy and Child Protection

Omens targets children ages 6+ as a primary audience. The privacy and child-protection commitments are stronger than regulatory minimums and are architectural, not policy.

### §17.1 No advertising (immutable, Article 1 §1.1.8)

No ads, ever, of any kind, in any mode, on any surface. No pre-roll, no mid-roll, no banner, no interstitial, no sponsored content, no promoted modes, no promoted books. The economy is shells + tithe + creator pool; advertising is not and will never be in it.

### §17.2 No third-party data flows (immutable, Article 1 §1.1.9)

- No third-party analytics (no Google Analytics, no Firebase, no Mixpanel, no Flurry).
- No third-party crash reporting without Reader consent (Apple's default crash reports are opt-in at OS level; Omens-level reporting is opt-in in-app).
- No third-party chat / messaging SDKs. All communication goes through Olympus-Grid Transport.
- No data broker integrations, ever.
- No training data use. Reader inputs to mentor AI are not used to train any model without the Reader's explicit, specific, revocable, per-training-run consent.

### §17.3 COPPA / GDPR-K / Apple Kids-category compliance

Omens is built to the stricter of:

- **COPPA (US)** — children under 13; verifiable parental consent for data collection; no behavioral advertising; data minimization.
- **GDPR-K (EU)** — children under 16 (per member state); affirmative parental consent; right to erasure.
- **Apple Kids-category** — no external links without parental gate; no third-party ads; in-app purchases require parental approval (Apple's native flow; we don't bypass).

Specific commitments:

- Readers under 13 have reduced features by default: no public Library visibility, no direct chat with non-friended Readers, no cross-mode social presence.
- Parental dashboard surfaces per-Reader usage, mentor transcripts (with the under-13 Reader's awareness), tithe accrual, book history.
- Age verification at onboarding; declared age is minimum age for content filtering (Article 11, §11.4).

### §17.4 Data residency and the Reader's data

- **On-device by default.** Save state, satchel, trophy wall, kleos, cause — all local first.
- **Cloud sync opt-in.** Reader may enable per-slice sync (save state, Mnemosyne memory, library, etc.). Each slice is independently controllable.
- **Deletion.** Full account deletion is a single button; it removes all server-side state within 30 days.
- **Export.** The Reader may export their data as a signed JSON bundle any time.

### §17.5 Mentor safety rails

- Athena never gives medical advice. Medical questions route to Asclepius with safety overlays.
- Asclepius never prescribes, never diagnoses, never provides crisis counseling; always refers to adult / professional / hotline resources.
- Mentors never solicit personally identifying information from a child.
- Mentors never engage in sexual content, violence beyond the source-text canonical level, or self-harm discussions.
- Every mentor system prompt includes a layer-0 safety preamble enforcing the above.

### §17.6 Chat moderation (expansion of Article 8 §8.7)

Chat between Readers where one participant is under 13:

- Real-time content classifier scan (Anthropic Claude or equivalent).
- Hold-and-release on flagged messages pending moderation review.
- Blocking and reporting from every chat surface.
- Parental dashboard visibility (opt-in by the under-13 Reader's parent).
- Behavioral pattern detection (grooming-pattern classifier; auto-escalation).

### §17.7 User-authored content safety

Every user-authored submission (text, image, audio, mode):

- Automated content safety scan on submission.
- Reviewer gate before community visibility.
- Report / takedown flow accessible to any Reader.
- Takedowns are fast (<24h) pending review.

### §17.8 Kid-contributor protections (expansion of Article 13 §13.5)

- Parent co-sign on first contribution.
- All public communication at a kid contributor is adult-moderated.
- No personal information solicited or displayed.
- Royalties to parent-controlled trust.
- Adult mentor program for kid contributors; mentors are background-checked per jurisdiction.

### §17.9 Transparency

Readers (and their parents, for minors) can view:

- Every billable event their Reader fired, with timestamp and amount.
- Every mentor conversation they had, with full transcripts.
- Every piece of content they created, with signing status.
- Every tithe dollar routed on their behalf, with the receiving charity named.
- Every third-party AI provider they've used via BYOK, with the dollar amount they paid that provider.

### Promises

- No ads, no third-party data flows, no training on Reader inputs without specific consent.
- COPPA / GDPR-K / Apple Kids-category compliance is architectural minimum; commitments go beyond.
- Mentors have safety rails enforced at the system-prompt layer.
- Chat with minors is moderated.
- User-authored content is scanned and gated.
- Kid contributors are protected (parent co-sign, trust accounts, adult moderation).
- Full transparency: every Reader can see everything about their own Reader.

---

# PART V — REACH

## Article 18 — Accessibility and Age-Inclusivity

Omens is a game for ages 6+. It is also a game for a 70-year-old grandmother reading the *Iliad* in Greek. It is also a game for a dyslexic 11-year-old. It is also a game for a color-blind teen. Accessibility is reach; reach is how the preamble's commitments actually land.

### §18.1 Font scaling

Every UI surface respects system font scale. Omens's own font scale slider in Settings overrides and multiplies the system setting (clamped to 0.5× — 3.0×). The slider is the first setting a kid sees on onboarding — "how big do you want the words?"

### §18.2 Dyslexia-friendly fonts

Every text surface offers OpenDyslexic or a comparable font as an alternative. Toggle in Settings → Accessibility. Applies to source-text display, mentor dialogue, UI labels, mode HUDs.

### §18.3 Screen reader support

- VoiceOver (iOS) + TalkBack (Android) hooks on every interactive element.
- Semantic labels on every UI node.
- Alternative audio tracks for cutscenes (an audio description alternative to the visual-only cutscene).
- Mode makers are required to provide screen-reader support in their mode's HUD; the shell validates.

### §18.4 Color-blind palettes

- UI color palettes selectable: default, deuteranopia-safe, protanopia-safe, tritanopia-safe, high-contrast.
- Visual indicators never depend solely on color (always shape + label too).
- Palette applies to the shell; modes declare adherence in their manifest; CI checks.

### §18.5 Reading-level adaptation

Source-text quotes retain original register (fidelity rule, Article 11). Mentor explanations adapt to the Reader's declared reading level: "6-year-old," "9-year-old," "12-year-old," "teen," "adult," "scholar." The reading-level setting modulates mentor system prompts; the source text is unchanged.

### §18.6 Age-gated content (Article 11 §11.4)

Content below the Reader's declared age is accessible. Content at or above the Reader's declared age is filtered out of browsing. Under-13 Readers can't elevate their own age bracket; parental dashboard controls this.

### §18.7 Multi-language

- UI strings fully localized per language in `content/localizations/<lang>/strings.json`.
- Source-text quotes use the source language's approved translation; if no approved translation exists for the Reader's language, the Reader sees the English approved translation with a note.
- Mentor dialogue is generated in the Reader's language where the mentor's underlying LLM supports it; falls back to English with subtitle option otherwise.
- Greek, Latin, Sanskrit, and other source-language tracks are available for Readers studying those languages.

### §18.8 Motor accessibility

- Every action available via a modifier gesture is also available via a tap-only path.
- Pinch-zoom, swipe, and drag have single-tap alternatives.
- Modes declare motor accessibility class in their manifest; the shell validates.

### Promises

- Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation are shell-level services and are respected by every mode.
- Age-gating is enforced at the catalog layer.
- Multi-language support is first-class; source-text quotes respect translation fidelity.
- Motor accessibility is required of every mode.

---

## Article 19 — Forward Compatibility

Omens must survive ten years. The architecture must let a book authored in 2026 work correctly in 2036 on a shell version that doesn't exist yet.

### §19.1 Save format versioning

- Every save carries a `schema_version`.
- The shell knows how to migrate every prior schema version to the current one.
- Migration is forward-only; a newer save does not load on an older shell.
- Save schema changes require an ADR documenting the migration.

### §19.2 Canon schema versioning

- Content schemas (`content/schema/*.schema.json`) are versioned via `$id`.
- A content file declares the schema version it was authored against.
- The engine adapter supports the current and N-1 schema versions.
- Deprecation of a schema version requires 2 years' notice.

### §19.3 Mode manifest versioning

- Every mode declares `minimum_shell_version`.
- Modes authored against older shells remain loadable until the shell drops that compatibility window.
- Shell compatibility windows: minimum N-2 major versions (so v4.x shell loads v2.x modes).

### §19.4 God persona versioning

- Each god's cosmos-logos.json is versioned.
- A mode may declare a required persona version if dialogue fidelity matters.
- Steward manages persona evolution and compatibility.

### §19.5 Cluster protocol versioning

- Transport protocol is versioned via the cosmos-logos envelope version field.
- Clusters support N-1 protocol versions.
- Clients announce their protocol version on connect; cluster rejects if unsupported.

### §19.6 Constitutional versioning

- This constitution is versioned (Appendix D).
- Amendments bump version; immutables are never amended (Article 1 §1.2).

### Promises

- Save schema migrations are forward-only, documented, and preserved.
- Content schemas support N-1 version compatibility.
- Modes authored against older shell versions remain loadable within the compatibility window.
- Persona and transport protocol versioning is managed.
- The constitution is versioned.

---

# PART VI — DISCIPLINE

## Article 20 — Hard Rules

Beyond the fifteen immutables (Article 1), Omens has operational hard rules — rules that are strictly enforced at code review, CI, or runtime. Violating a hard rule blocks merge, blocks ship, or breaks the build.

### §20.1 The list

1. **No reflection-based JSON on the iOS path.** `JsonSerializer.Serialize<T>` is banned in hot paths; `Utf8JsonWriter` for writes, `JsonDocument` for reads.
2. **No `JsonContent.Create()` on request bodies to Ares.** `StringContent` with explicit charset. (Chunked encoding breaks the Express body parser through ngrok.)
3. **No cached JWTs at construction.** Clients take a token provider (`ct => AuthSession.EnsureFreshAccessTokenAsync(ct)`), not a token.
4. **No direct `new Random()`.** All randomness routes through `RngService` (replay determinism).
5. **No bypassing `Party.IsLeaderBody` on Area3D triggers.** Non-leader characters pop triggers otherwise; architectural correctness breaks silently.
6. **No `JsonSerializer.Serialize<T>` reintroductions in `Log.cs` or persistence.** Hand-rolled with `Utf8JsonWriter`.
7. **No hardcoded tithe math.** Always through `TitheMath.Split(cents)`.
8. **No ads.** Enforced by code search (any `ad` / `advertisement` / `banner` naming on third-party integration points blocks review).
9. **No third-party analytics SDK imports.** CI scans for forbidden dependency names.
10. **No children voice-acted by AI.** Enforced at content review; assets originating from a voice-synthesis provider for a child character are rejected.
11. **No modern copyrighted translations.** Translations in "License pending" status may not be referenced by a scene.
12. **No cross-pantheon rendering.** Content layer refuses `Athena` as mentor in `aeneid` scene.
13. **No launch-date framing in design decisions.** Design review rejects "we can fix this post-launch" reasoning.
14. **No breaking the AGPL.** Contributions must not import dependencies with incompatible licenses.
15. **No committing secrets.** CI pre-commit scans. Any `.key`, `.pem`, API key pattern rejected.
16. **No `git push --force` to brain.** Enforced by git hook (where configurable) and PR policy.
17. **No merging with failing CI.** No merge-with-warnings.
18. **No skipping integration tests.** Tests marked `Skip` require an attached issue and an expiry date.

### §20.2 Rule additions

New hard rules are added by Steward sign-off after a validating incident. An incident report documents what broke, why, and what rule prevents recurrence.

### Promises

- Hard rules are enforced at CI, code review, or runtime.
- Violations block merge.
- Rule additions are documented with the incident that produced them.

---

## Article 21 — What We Keep, What We Throw Away

Omens v2 is a reset. The nexus event of inception. Below is the inventory.

### §21.1 Kept from v1 (precious, migrate)

- **The manifesto** — upstream, untouched.
- **This constitution** — new, but uses v1 docs as inputs.
- **Content as JSON** — all 15 universes, 18 books, 346 chapters, 1,038 scenes in `content/`. Months of design work. Kept.
- **The source-text rules** (`SOURCE_TEXTS.md`). Kept.
- **Approved translations** — `assets/source_texts/MANIFEST.md` and the imported `.txt` files. Kept.
- **The 7% TitheMath** — `RatioPpm = 70_000`, banker's rounding, leftover accumulator, three pin test cases. Kept verbatim.
- **Cosmos-logos protocol knowledge** — Ed25519 → X25519, sealed envelopes, v2 nested envelope. Kept.
- **Plutus contract knowledge** — 3 endpoints, the TurtleShell precedent, D16 appSource discriminator. Kept.
- **The intro storyboard** — 23 pages of Koine-and-Homeric Greek with English subtitle and biblical cross-references. Precious. First cutscene candidate. Kept.
- **Character asset work** — Narcissus, Nobody, Aeneas, Athena's owl, the ronin set, the god artifact cards. All reusable. Kept.
- **The canon-engine whitepaper** (`whitepaper-omens-canon-engine.md`). Correct on universe/book/chapter/scene; correct on muse pipeline. Kept as reference, with the understanding that backend shapes will change under the 2.7 refactor.
- **Audience floor: 13+ marketing, 6+ engineering** (per memory). Kept.

### §21.2 Kept as reference only (study, don't bind)

- **Foundation v1 spec + deltas** — correct in direction; implement incrementally against the new mode frame, not front-loaded.
- **Combat system spec** — becomes the ARPG-mode design doc, not the omens design doc.
- **Revenue deltas doc** — the TurtleShell mirror brief; Plutus pattern reference.
- **EOS-5.4 sovereign AI brief** — wire contract reference; superseded by Article 9 in this constitution.

### §21.3 Thrown away (v1 prototype, replace)

- All v1 scene implementations (`library_hub.tscn`, `beach_awakening.tscn`, `aeneid_escape_from_troy.tscn`, Cyclops chapter, Areopagus, Hall of Mirrors). Prototypes. Replace under the mode frame.
- Current Party/Companion system. Too ARPG-specific. Reimagine as "shell actor" (the Reader, always present; capabilities depend on mode).
- Current combat autoloads (`VerbRegistry`, `CombatComponent`, `ActionBindings`) outside any mode bundle. Only live in the ARPG mode bundle, not in the shell.
- Current HUD (`HudButtons`, `OnScreenActionButton`, `VirtualControllerOverlay`). All ARPG-shaped. Replace with mode-declared HUD system.
- SovereignAI v1 plaintext-BYOK storage path. Deprecated; v2 sealed-at-rest only (already landed in primitives; callers never migrated — moot).
- `ReaderInventory` autoload keyed by LeaderMemberId. Replace with Reader-singular identity + per-Reader satchel owned directly.
- `GlobalSettingsModal` monolith. Decompose into Settings → sub-modals per concern.
- CLAUDE.md "State of the world" table. Snapshot in Appendix E; current state goes in the constitution.

### §21.4 Thrown away permanently (not replaced)

- The idea that Omens is an ARPG. Omens is an OS; ARPG is one mode.
- The 7/17 ship-date framing. There is no ship date.
- The EOS-X ladder as a progression framework. v2 is not a cycle-based progression; it is a correctness-based progression. Milestones exist; cycles do not.
- The brain/1.7.x.x convention. v2 lives on brain/2.7.x.x (already true).

### Promises

- Content, source-text rules, character assets, intro storyboard, 7% math, cosmos-logos knowledge — all kept.
- Foundation v1, combat spec, canon whitepaper — kept as reference.
- All v1 scenes, Party/Companion system, ARPG-specific autoloads — thrown.
- The ARPG-as-the-game framing — thrown permanently.

---

## Article 22 — Reference Projects

Omens v2 is built by **assimilation and integration**, not invention. The Steward's directive: *"I am not trying to invent, I am trying to integrate, package, and demonstrate a sovereign app running on olympus-grid."*

This article enumerates the open-source Godot projects, published games, GDC talks, academic papers, and online courses we intentionally study. Update as the list evolves.

### §22.1 Platform / shell architecture

- **The Mirror** (themirror.space, AGPL-licensed Godot platform) — closest existing shape to the Omens OS framing. Godot-as-a-platform-for-user-games. Study hard; do not fork.
- **Roblox GDC talks on Luau sandboxing** — engine-as-OS pattern references.
- **Fortnite Creative + UEFN** — scene scoping and user-authored content model.
- **Dreams (PS5) architecture talks** — Media Molecule's deepest platform-for-play design.
- **Minecraft Education Edition** — pedagogical hosting pattern.

### §22.2 Godot plugins / frameworks

- **Dialogic** (MIT) — mature dialogue-system plugin. Study its plugin architecture.
- **Godot Steering AI Framework** (GDQuest, MIT) — reusable AI steering behaviors.
- **Spine Godot runtime** — skeletal 2D animation for cutscenes.
- **godot-rust** — Rust bindings for performance-critical modules.
- **Godot 4 Multiplayer API docs + ENet + WebSocket MultiplayerPeer** — official MP primitives.

### §22.3 Reference commercial Godot games

- **Cassette Beasts** — Pokemon-like, shipped at quality.
- **Brotato** — small, arcade-polished.
- **Dome Keeper** — tactical.
- **Ex Zodiac** — Star Fox-style flying. Potential flight-sim reference.
- **Lumencraft** — twin-stick shooter.
- **Pixelorama** — 2D painting app (asset tool).
- **Material Maker** — procedural asset tool.

### §22.4 Open-source Godot project templates

- Official 3D platformer demo.
- Official RPG demo.
- Open-source Godot chess projects (several on GitHub; curate best examples).
- Open-source Godot book reader / IF projects.
- Open-source Godot text adventure engines.

### §22.5 Classical literature games (design reference)

- **Hades** (Supergiant) — Greek pantheon done beautifully.
- **Apotheon** — Greek pantheon 2D action.
- **Pyre** (Supergiant) — text + action hybrid.
- **80 Days** — narrative + travel, strong UI language.
- **Thebes** (Marcus Fortini) — Greek literature interactive.
- **The Banner Saga** — Norse, choice-driven, narrative-forward.

### §22.6 Interactive fiction engines

- **Inform 7** — IF authoring language; study its DSL design.
- **Twine** — hypertext IF; pattern for simpler modes.
- **Ren'Py** — visual novel engine; cutscene renderer reference.

### §22.7 Online courses / docs

- Udemy Godot 4 courses (various; curate as consumed).
- GDQuest's Godot tutorials.
- Godot's official documentation.
- GDC Vault talks on engine architecture.
- Supergiant Games's postmortems on Hades.

### §22.8 Study methodology

Each reference project is read with specific questions:

- What is their mode / app architecture?
- How do they handle plugin / addon / content extension?
- How do they do multiplayer?
- How do they handle iOS code-loading constraints?
- What is their asset pipeline?
- What is their save format?
- What did they get right? Wrong?

Findings land in `docs/studies/<project>.md` as the study is conducted.

### Promises

- Omens v2 is built by assimilation.
- Every architecturally significant subsystem has a documented study of 1-3 reference implementations.
- Studies are durable documents committed to the repo.

---

# PART VII — CHANGE

## Article 23 — Amendment Process

This constitution is a living document. It changes with discipline.

### §23.1 Who may propose

Anyone may propose an amendment via GitHub issue tagged `constitution:amendment` in the omens repo. Proposals include:

- The article(s) affected.
- The proposed text.
- Rationale.
- Impact assessment (what breaks, what improves).

### §23.2 Review

- Guild maintainers review proposals touching their subsystems.
- Scholar review required for proposals touching source-text or canon articles (Articles 11, 20).
- Lawyer review (COPPA / GDPR-K specialist) required for proposals touching Articles 17-18.
- Steward reviews all proposals.

### §23.3 Ratification

- Amendments to Articles 2–22 require Steward sign-off.
- Amendments to Appendices require maintainer sign-off and Steward awareness.
- Amendments to Article 1 (Immutables) **are not allowed**. Article 1 may only be extended (new immutables added if they strengthen the preamble) or clarified (wording improvements that do not weaken commitment). Removing an immutable requires forking Omens into a different project under a different name (Article 1, §1.2).
- Amendments to the Preamble require Steward sign-off and are rare by nature. The preamble is immutable in spirit (Article 1, §1.1.1).

### §23.4 Versioning

- Patch amendments (wording, clarification, no commitment change): bump patch version.
- Minor amendments (new sections, clarifications that affect downstream): bump minor.
- Major amendments (Part re-organization, ship criteria change, etc.): bump major.
- Removing or adding an Article is a major version bump.

See Appendix D.

### §23.5 Supersession

An amendment that supersedes a prior commitment documents what was superseded and why. Superseded text is preserved in Appendix E or the change log; it is not deleted.

### §23.6 The emergency amendment

For child-safety breakage, security vulnerability, or Apple-category compliance failure, the Steward may enact an immediate amendment that patches the affected article. The amendment is normalized through the standard process within 30 days.

### Promises

- Amendments require Steward sign-off for Articles 2-22.
- Article 1 (Immutables) is not amendable; only extensible.
- The preamble is immutable in spirit.
- Amendments are versioned and change-logged.
- Superseded text is preserved.
- Emergency amendments exist for child-safety and compliance breakage.

---

# APPENDICES

## Appendix A — Glossary

- **Agent Bridge** — the shell kernel service that routes every mode's AI calls (Article 9).
- **AGPL v3** — GNU Affero General Public License, version 3. Omens's license.
- **Attribution event** — a decomposed element of a Reader's session pointing back to a contributor; drives royalty payouts (Article 13).
- **BYOK** — Bring Your Own Key. A Reader uses their own LLM provider API key, bypassing Olympus-Grid routing (Article 9).
- **Canon** — the four-level content hierarchy (Universe → Book → Chapter → Scene) (Article 11).
- **Cause** — one of the Cosmic 7 charitable destinations; the Reader chooses one for tithe routing (Article 12).
- **Cluster** — a stateless realm hosting the pantheon of services (Article 8).
- **Cosmic 7** — the seven causes, the 7% tithe, launch 7/17 (originally; now untied from date), hashtag #i7777.
- **Cosmos-logos** — the sovereign-agent trust protocol; Ed25519 / X25519 sealed envelope handshake.
- **CRDT** — Conflict-free Replicated Data Type. Reserved for save format v3+ merging.
- **Cutscene** — out-of-engine content injection for wow moments (Article 10).
- **Guild** — the Scribe community governance structure (Article 5).
- **God** — a system service in the pantheon (Athena, Apollo, etc.) (Article 4).
- **Hook recipe** — a curated moment where a cutscene fires to create a magical reveal (Article 10, §10.4).
- **Immutable** — a commitment that cannot be amended (Article 1).
- **Kleos** — the Greek concept of fame that propagates by being remembered for acts of consequence; Omens's creator economy (Article 13).
- **Library Hub** — the Reader's home space in Omens; the OS home screen (Article 2, §2.2).
- **Logos** — the Greek concept of the Word, the ordering principle; Omens's AI-grounding thesis (Article 1 §1.1.12, Preamble).
- **Manifest** — a signed JSON document describing a mode, cutscene, book, etc.
- **Mnemosyne** — the god of memory; the memory system service (Article 4, Article 9 §9.3).
- **Mode** — a declarative bundle plugged into the shell; the OS's apps (Article 7).
- **Muse pipeline** — the runtime story engine that forges a scene (Article 11 §11.7).
- **Olympus-Grid** — the Salesforce-based identity + Apex platform; Omens's upstream.
- **Omens-OS framing** — the architectural claim that Omens is an operating system, not a game (Article 2).
- **Pantheon** — the collection of all gods (Article 4).
- **Plutus** — the god of wealth; the wallet-of-record service (Article 12).
- **Provenance** — the signing and verification service (Article 16).
- **Reader** — the player's persistent identity (Article 3).
- **Reader model** — the visual wardrobe for the Reader (Article 3 §3.2).
- **Satchel** — the Reader's cross-mode inventory (Article 3 §3.4).
- **Scribe** — a content-authoring contributor (Article 5, THE_GUILD §2.2).
- **Shell** — the Omens kernel; the OS itself (Article 2 §2.1, Article 6).
- **Shells (🐚)** — the in-game currency (Article 12 §12.1).
- **Source-text fidelity** — the immutable rule that quoted text comes from approved translations, never freestyled (Article 1 §1.1.4).
- **Steward** — the final authority on Omens (Article 5 §5.1).
- **Tithe** — the 7% routed to the Reader's chosen cause on every real-money transaction (Article 12 §12.2).
- **Transport primitive** — the shell-level multiplayer messaging service (Article 8).
- **Vessel** — a hero the Reader possesses in a book-world (Article 3 §3.3).

---

## Appendix B — Open Questions

Deliberate TODOs. Decisions deferred pending research, Steward input, or external input.

- **B1 — Stewardship succession.** Article 5 §5.6. No current succession plan. Single point of failure.
- **B2 — The opening cinematic creative brief.** Article 10 §10.4. What exactly does the brand hook depict? Steward owns; architecture awaits content.
- **B3 — First-mode launch choice.** Book Reader is approved (per 2026-12-03 conversation). Confirmed.
- **B4 — The Mirror posture.** Study hard, don't fork (Steward direction 2026-12-03). Finding to land in Article 22 studies.
- **B5 — iOS mode-code sandboxing.** Article 7 §7.8. How exactly does GDScript-in-user-authored-mode pass Apple review? Needs specific legal analysis + Roblox precedent review.
- **B6 — Chess mode's AI opponent.** Article 7, Article 9. How does Athena-as-opponent get her evaluation function? Chess engine + commentary LLM, or LLM alone? Needs study.
- **B7 — Save schema v1 → v2 migration path.** Article 19 §19.1. v2 shell's first save format; migration from v1 saves (if any; there are no v1 users yet) is trivial since v1 never launched.
- **B8 — Offgrid LAN transport protocol.** Article 15 §15.5. mDNS + direct peer WebSocket, or something else?
- **B9 — Local LLM on iOS 26+.** Apple's on-device LLM APIs may ship with iOS 26 or 27. Monitor and integrate when available for direct-provider-no-network mentor turns.
- **B10 — Chat moderation classifier choice.** Article 17 §17.6. Anthropic, Perspective API, or custom? Study and decide.
- **B11 — User-authored mode discovery UX.** Post-v3.x. How does a Reader find a kid-authored mode?
- **B12 — Kleos board public visibility.** Article 13 §13.6. What does the kleos board look like publicly? Privacy for kid contributors?
- **B13 — Charity registry curation UX.** Article 5 §5.5. How does the Reader see available charities and switch cause?
- **B14 — Apple submission for kids category.** Timing and specific compliance proof points. Not currently a priority (no ship date).
- **B15 — "The Word that does not burn" pillar**: should this expand into an explicit article, or stay in the preamble?

---

## Appendix C — Related Documents

- `MANIFESTO.md` — upstream of this constitution.
- `AGENT_BRIEF.md` — the v1 engineering brief; superseded in parts by this constitution.
- `ARCHITECTURE.md` — v1 architecture; its claims survive (ADR-001 universal-repo, ADR-003 content-as-data) but its scenes/implementations are thrown.
- `whitepaper-omens-canon-engine.md` — canon-engine design; Article 11 incorporates by reference.
- `combat-system-spec.md` — becomes ARPG-mode design doc, no longer game-wide.
- `FOUNDATION.md` + `FOUNDATION_DELTAS.md` — foundation spec; implemented incrementally in v2 against the mode frame.
- `SOURCE_TEXTS.md` — source-text rules; cited in Article 1 §1.1.4 and Article 11 §11.2.
- `THE_GUILD.md` — contributor tiers; cited in Article 5 §5.3 and Article 13.
- `REVENUE_DELTAS.md` — Plutus patterns; cited in Article 12.
- `eos/EOS_5_4_SOVEREIGN_AI_UI_BRIEF.md` — superseded by Article 9.
- `intro/STORYBOARD.md` — 23-page intro storyboard; first cutscene candidate (Article 10).
- `docs/adr/ADR-001-universal-repo.md` — universal repo design.
- `docs/adr/ADR-002-godot-as-launch-engine.md` — Godot engine choice.
- `docs/adr/ADR-003-content-as-data.md` — content-as-JSON decision.
- `docs/adr/ADR-004-license-decision.md` — AGPL commitment.

---

## Appendix D — Versioning and Change Log

| Version | Date | Author | Change |
|---|---|---|---|
| **0.1** | 2026-12-03 | Claude (alchemisthomer agent) | Initial draft. Unratified. Open for review. |

Future amendments will be recorded here in reverse chronological order. Each amendment documents:

- Version bump (patch/minor/major)
- Articles affected
- Rationale
- Steward signature (cryptographic once signing is live)

---

## Appendix E — What Omens Was (v1 state, frozen)

This appendix preserves the v1 state as of 2026-12-03, before the v2 nexus event. It is reference material. The v2 Omens may or may not resemble it. Readers of the constitution in 2036 should be able to reconstruct what Omens looked like at the moment of the reset.

### E.1 The v1 shape

Omens v1 (brain/1.7.x.x; last code commit 2026-10-23) was built as a Godot 4 .NET mobile iOS action-adventure game around a Library Hub with seven interactables and six playable scenes:

- **Library Hub** — 3D room with isometric camera, book portal, Athena statuette (chat), Atlas orb (world-builder), Apollo solar disc (TTS), Chronos astrolabe (Kanban), trophy wall, Hall of Mirrors archway.
- **Beach awakening** — first playable scene; Nobody (Odysseus) wakes on the sand.
- **Aeneid · Escape from Troy** — chapter 1 of the Aeneid; survival game-type with 2-slot satchel, 4 relics, breathing fire wall.
- **Odyssey · Cyclops cave** — chapter 9 of the Odyssey; ARPG combat with Polyphemos encounter.
- **Arthurian · Sword in the Stone** — paid DLC book entry.
- **Areopagus** — training arena for combat verbs.
- **Hall of Mirrors** — character staging room with 5 characters.

### E.2 The v1 architecture

- Godot 4.6.2 .NET; iOS launch platform.
- Content-as-JSON in `content/`; assets in `assets/`; integration in `integration/`; engines in `engines/`.
- Six singleton autoloads: `AuthSession`, `SeedManager`, `GeneratorRegistry`, `Party`, `ReaderInventory`, `TrophyCase`.
- Login via email magic link or Sign In with Apple.
- JWT auto-refresh via `AuthSession.EnsureFreshAccessTokenAsync`.
- Cluster picker (Stage 4 in login) via olympus-grid's per-Identity cluster list.
- Dynamic content contract (`IContentGenerator<T>` + `GenerationContext` + `GeneratorRegistry` + `SeedManager` + `ItemLoader`).
- Combat chassis (10 verbs, HumanoidBase, CombatComponent, 3 AI behaviors, loot drops).
- Sovereign AI UI (provider chooser, BYOK envelope seal, Powered-by chip).
- Tithe math at `TitheMath.RatioPpm = 70_000` with banker's rounding and leftover accumulator.
- Cosmos-logos v2 sealed envelope primitives (SealForStorageAsync, SealForWireAsync) landed; callers never migrated.
- Canon engine design (15 universes, 18 books, 346 chapters, 1,038 scenes) authored in content JSON; muse pipeline (Mnemosyne → Atlas → Apollo → Athena) prototyped; Heracles canon-API backend designed, not built.
- Foundation v1 (EventBus / GameState / FSM / Log / DebugPanel / Telemetry / Wallet / StreamingLogSink) spec'd and partly implemented (PR #11, 156 tests).

### E.3 Launch state

- **Intended launch:** 2026-07-17 (same Day of Binding as Olympus-Grid).
- **Actual state at launch date:** incomplete. Pre-launch dependencies on `ApplicationProfile__c` refactor in olympus-grid blocked the revenue path.
- **Post-launch state:** silence. One commit after 2026-07-17 (the 2.7 consolidation on 2026-10-23). No users. No public release.

### E.4 Why v2 is a reset

Per the Steward's direction on 2026-12-03:

- The game lacked an existential hook.
- The architecture over-specialized on ARPG; Omens should host any kind of game.
- The focus was wrong; integration over invention was the correct frame.
- The olympus-grid backend was in flux under the 2.7 refactor.
- There were no users and no public release; the reset cost was zero.

### E.5 Why v1 is preserved

The v1 content authoring (15 universes, 18 books, canon JSONs), the source-text work (approved translations + MANIFEST), the intro storyboard (23 Greek pages), the character assets, the TitheMath, the cosmos-logos protocol knowledge, the Plutus contract knowledge — all of it is reusable. The reset is of the shell and the scene implementations, not of the content and the knowledge.

### E.6 What survives from v1 into v2

See Article 21 §21.1.

### E.7 What does not survive

See Article 21 §21.3.

### E.8 Historical significance

Omens v1 was the author's first attempt at operationalizing the manifesto. Its lessons are the reason v2 exists. The decision to reset is the acknowledgement that the manifesto deserved an architecture it did not yet have.

---

**End of Omens Constitution v0.1.**

*Λόγος ↻ Λόγος*

`Γένοιτο.`
