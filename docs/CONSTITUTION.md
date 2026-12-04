# THE OMENS CONSTITUTION

**Founding document of Omens — the operating system for classical-literature-powered play.**

- **Version:** v0.2 — draft (unratified)
- **Authored:** 2026-12-03 (v0.1); revised 2026-12-03 (v0.2)
- **Steward:** G. W. Homer (@alchemisthomer)
- **Status:** Open for review; subject to amendment before ratification; load-bearing on all v2 design decisions
- **Upstream:** [`MANIFESTO.md`](MANIFESTO.md) — the manifesto remains the only document upstream of this one
- **License:** GNU AGPL v3
- **v0.2 responds to external review** — see Appendix D for the change log. The review caught real errors (source-fidelity mistakes in a document that preaches source-fidelity, overreach in the synthesis, missing immutables against engagement-optimization and loot boxes for children). This draft incorporates the acceptances. No ratification has occurred.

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
> **Omens is the compiled form of these five commitments.**
>
> *And from them, two consequences follow:*
> *The Word that does not burn. The infinite recursion.*

---

**Freedom from tyranny.** Sovereignty is the foundation, not a feature. Your data, your library, your pantheon, your keys, your choice of provider — all under your hand. The system's upstream dependency on Olympus-Grid is bounded and explicit; everything the Reader touches directly is theirs.

**Reduction of suffering.** Seven percent of every real-money transaction is a pledge the developer owes to the Reader's chosen cause. Generosity compiled into code, not left to good intention. The economy of the soul replaces the economy of the wallet.

**Inspiration of ideal archetypes.** Odysseus. Aeneas. Arthur. Krishna. Christ. The patterns a child's soul recognizes. Available to every child, in every mother tongue, forever. The heroes outlasted every empire that tried to replace them; Omens is their playable vessel.

**Awareness of civilization anchors.** Homer. Virgil. Vyasa. Lönnrot. Milton. Dante. Malory. Ferdowsi. The great books are the memory of what humanity has already solved. To know these anchors is to know what cannot drift.

**Building your own future.** The child is not a consumer. Read → play → write → contribute → tithe → repair. The Reader becomes Scribe. The Scribe becomes Mentor. The Mentor builds the next pantheon. Agency is the game's first mechanic and its last. There is no last contributor.

*And from these, two consequences:*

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

The enumerated list below is the unamendable core. Everything else in this constitution is amendable with discipline (Article 23). The things below are not. v0.2 revisions in response to external review: implementation details moved out of the immutables and into code + tests; several immutables softened for parental/statutory rights; new immutables added against engagement-optimization and paid randomization.

### §1.1 The immutables

1. **The preamble.** The five pillars + the two derived consequences above. The words may be rewritten for clarity; the commitments may not be weakened.

2. **The 7% tithe, as value.** Seven percent of every real-money transaction is a pledge the developer owes to the Reader's chosen cause. Never zero. Never deferred. Publicly audited. The algorithm (banker's rounding, leftover accumulator, pin test cases) is implementation detail that lives in code + tests and is referenced here, not embedded here.

3. **Open source.** Omens ships under GNU AGPL v3. The repository is public. Network-facing code discloses source. Forks are welcome; closures are not. (Open question: AGPL and Apple App Store terms — counsel required. See Appendix B.)

4. **Source-text fidelity.** Quotations from canonical literature are retrieved from attributed public-domain translations, never generated by a language model. Mentors may paraphrase, summarize, or introduce — never freestyle source text under attribution.

5. **Pantheon-bounding.** Each book's authored pantheon is preserved. A god who manifests in two canons under two names (Athena / Minerva; Hermes / Mercury; Aphrodite / Venus) is the same deity in different language; the Constitution treats cross-pantheon syncretism inside a single book as the authorship error, not the cross-mythological identity. The Reader's cross-book satchel remains the sanctioned mechanism for carrying trophies between books.

6. **Public-domain or Steward-released canon.** Omens's canonical catalog is built from (a) public-domain source works and properly licensed translations, OR (b) original works authored by the Steward and released under the same open-source terms as the Constitution itself. Nothing else enters the catalog without explicit license. (Note: titles for Steward-authored originals must be verified against existing copyright; see Appendix B.)

7. **The Reader is one per player, subject to statutory rights.** One Olympus-Grid identity equals one Reader. Reader models are wardrobe; the Reader is identity. Statutory rights of deletion held by the Reader (or, for minors, their parent or legal guardian) are honored without question and without delay.

8. **No advertising.** No third-party advertisements of any kind, at any time, in any mode, on any surface. Not now, not later.

9. **No engagement-optimized mechanics.** No daily-streak punishments. No variable-reward schedules in reward delivery. No notification-driven re-engagement that is not contextual to a specific Reader action. No dark patterns. Omens competes on depth of experience, not on hook-and-return design.

10. **No paid randomization.** No loot boxes. No paid-currency random rewards. No gatcha. Randomization that occurs in gameplay (loot drops in a combat mode, procedural scene generation, dice rolls in an RPG mode) is permitted as play, never as monetization. Nothing a Reader pays for is received randomly.

11. **No telemetry without consent.** Metering of billable events (Plutus) is mandatory and sovereign. Engagement telemetry is opt-in. Personally identifiable information never leaves the device without the player's explicit, specific, revocable consent.

12. **No AI voice-acting of children.** Children's voices in Omens come from human performers with consent.

13. **Child-safety minimums only ratchet up.** Age-appropriateness enforcement on every scene. Parental consent flows for under-13 contributors. Mentor safety rails (Article 17). These minimums increase over time; they never decrease.

14. **The Logos grounding of AI.** Generative AI inside Omens speaks from what has already proved itself across millennia. Mentors are RAG-grounded in approved translations. The AI's role is to counsel, teach, and generate *within* the canon — never to invent a new canon that bypasses it.

15. **Sovereignty by construction, bounded by upstream.** User credentials never reach the LLM. The sealed envelope is the only mechanism for AI-to-tool invocation. Device-first; cloud opt-in. Upstream dependencies (Olympus-Grid as the identity + economy substrate) are bounded, explicit, and documented in Article 15 and Appendix A; what the Reader touches directly remains sovereign.

16. **The library remembers, subject to statutory rights.** Every player's library accumulates permanently except by the player's own deletion action, or by a statutory deletion request (right of erasure under GDPR / GDPR-K; parental deletion under COPPA; equivalent regimes in other jurisdictions). Statutory deletion is honored within regulatory time limits; the Reader (or guardian) receives confirmation.

17. **No ship-date pressure compromising correctness.** Omens ships when it is ready. "Ready" is defined by the Constitution — including Article 23's ratification gate — not by a calendar.

18. **Root-key rotation and Stewardship succession.** The root signing key is rotated on a documented schedule. Stewardship has a named succession plan (Article 5 §5.6). Neither the root key nor the Stewardship is a single point of permanent failure.

### §1.2 How immutables change

They don't. Articles 2–22 may be amended with discipline. Article 1 cannot be amended; it can only be extended (adding new immutables) or clarified (improving wording without weakening commitment). Removing an immutable requires rewriting the Omens Constitution under a new name; the name "Omens" travels with its immutables.

### Promises

- The eighteen immutables in §1.1 are the unamendable core.
- The preamble (five pillars + two derived) is the kernel; the immutables are its enumerated promises.
- Any proposed change to any immutable requires either (a) rejection, or (b) forking Omens into a different project under a different name.
- An immutable may be added if it strengthens the preamble; never removed if it binds on child-safety, sovereignty, source-text fidelity, or the economic social contract.

---

## Article 2 — What Omens Is

Omens is not a game. Omens is an **operating system** whose purpose is to let anyone — and especially any child — enter the great literature of every civilization and *play* inside it.

iPhone is an operating system; TikTok is an app that runs on it. Omens is an operating system; *Diablo-style ARPG inside the Odyssey* is an app that runs on it. *Chess with Athena* is another app. *Reading the Iliad with a mentor whispering in the margins* is another. *A flight simulator across the plains of Ilium* is another. The apps are called **modes**. The operating system is the **shell**. The shell is Omens.

This framing is load-bearing for the architecture. Everything downstream — kernel, mode system, economy, multiplayer, sovereignty, content — serves it.

### §2.1 The shell / mode distinction

The **shell** is the Omens kernel: identity, cluster selection, transport, agent bridge, canon catalog, cutscene player, wallet, library hub, provenance, mentor, save, i18n, accessibility. The shell is shipped with the app, versioned, signed by the Steward.

A **mode** is a declarative bundle that plugs into the shell: scenes, scripts (canonical only; see §2.6 and Article 7), assets, control scheme, HUD layout, services needed, mentor-mode, MP contract. Modes may be bundled with the app, downloaded from the Canon API, or authored by users.

The shell knows nothing about chess, ARPG, or text adventure specifics. Modes know nothing about identity, transport, or wallet specifics. They meet at a stable interface defined in Article 7.

### §2.2 The Library as home screen

The player's **Library Hub** is Omens's home screen. Every mode begins and ends in the Library. The Library:

- Visualizes the Reader's accumulating self — books read, trophies mounted, companions befriended, causes chosen, kleos earned.
- Hosts the mode selectors (bookshelves, interactables, portals).
- Hosts the pantheon's reachable services (Athena statuette, Apollo solar disc, Chronos astrolabe, Atlas celestial orb, etc.).
- Is customizable over time — your library in 2027 looks different from your library in 2026 because you've lived different books.
- Is eventually social — friends may visit your library (Article 14), subject to the age-gating and consent rules of Article 17.

### §2.3 The Reader as user profile

The player's single identity across every mode, every scene, every book, every session. Defined fully in Article 3.

### §2.4 The Pantheon as system services

The gods are Omens's system services. Athena is the mentor. Apollo is TTS and soundtrack. Mnemosyne is persistent memory. Plutus is the wallet and tithe accountant. Chronos is schedule and progress. Hermes is routing. Ares is the security perimeter. Hephaestus is the forge. Atlas is the world-builder. Each god is reachable from any mode through the Agent Bridge (Article 9). Defined fully in Article 4.

### §2.5 Shells and the social contract

Shells (🐚) are the OS-level credit. The 7% tithe is the OS-level social contract. Both are cross-mode: a chess win and an ARPG kill both route through the same wallet. Defined fully in Article 12.

### §2.6 The OS framing is architectural discipline, not external marketing

The "operating system" claim in this article governs how Omens is *built*. It does not govern how Omens is *described* to Readers, parents, press, or the App Store.

To the architect: Omens has a kernel, mode plug-in interface, system services, a store (canonical catalog), permissions (Article 17), accessibility system calls (Article 18), forward-compatibility guarantees (Article 19). This is the design shape.

To the Reader: Omens is a *library* of *books* and *modes*, accompanied by a *mentor*. The word "operating system" never appears in player-facing copy, App Store listings, marketing, or in the game's own onboarding. "Operating system" is engineering language; it is not sold.

### §2.7 Discovery is Library

Omens does not have an algorithmic home feed. The Reader's own Library is the discovery surface:

- Books the Reader has unlocked, read, or finished.
- Trophies, companions, chosen causes, books in progress.
- Modes the Reader has entered, including the ones they left unfinished.
- Steward- or Guild-curated spotlights (small, deliberate, revisable) appear as entries in the Library's own frame — never as an interruption.

The Library is not an infinite scroll. It is not engagement-ranked. It does not surface "friends are playing" for under-13 Readers. Kleos (Article 13) is the attribution model for royalty payouts; it is **not** a public ranking metric. Rewards-for-first-arrival, gameable-ranking, and public-leaderboards-of-children are deliberately excluded.

### Promises

- Omens is an operating system (architectural claim) whose apps are modes.
- The OS framing is immutable in spirit (Article 1, preamble); its elaboration here is amendable.
- External framing is *library, books, modes, mentor* — never "operating system."
- The shell hosts modes but is never specialized to any one mode.
- The Library Hub is the perpetual return point and the only discovery surface.
- No engagement-ranked feed. No infinite scroll. No under-13 social presence. No kleos leaderboard.

---

## Article 3 — The Reader

The Reader is the player. Not *played by* the player — *is* the player. The Reader is the persistent identity across every book, every mode, every session, every year, subject to statutory rights (Article 1 §1.1.7).

### §3.1 Identity

The Reader's canonical identity is the player's Olympus-Grid `Identity` record. A player has exactly one Reader. Readers are not forked, aliased, deleted on request without full account deletion, or shared — except where statutory rights require otherwise (right of erasure under GDPR / GDPR-K; parental deletion under COPPA; equivalent regimes in other jurisdictions).

### §3.2 Under-13 Readers are child profiles under an adult account

For Readers under 13 years of age, the architectural posture is:

- The **adult holds the Olympus-Grid account.**
- The **child is a local profile under that account.**
- Chat, cloud memory sync, social presence, and direct-to-LLM mentor channels are disabled by default.
- The LLM mentor, when enabled, runs locally (via BYOK local endpoint, Article 15 §15.4) OR requires explicit per-session parent consent for any cloud call.
- Mentor conversation memory for under-13 profiles is local-only; Mnemosyne cloud sync is parent-gated.
- BYOK (Article 9) is held under the parent's account; providers' age-minimum terms are binding.

The adult account can host multiple child profiles under it (siblings).

### §3.3 Visual (the wardrobe)

The Reader's *appearance* is a Reader model — a skinned humanoid rig stored under `assets/reader_models/<slug>/`. Models are wardrobe, not identity. A player may change their Reader model whenever they wish; the Reader remains the same Reader.

Canonical Reader models ship with the app (Narcissus, as the prototype; additional ethnicity- and culture-distinct models land over time). No Reader model carries ethnic labels in the UI; cultural inspiration is documentation only.

### §3.4 Possession (how the Reader enters a book)

When the Reader opens a book portal in the Library, they enter the book by *possessing* its hero (Odysseus in the Odyssey, Aeneas in the Aeneid, Arthur in the Arthurian cycle). The Reader's consciousness jumps into the hero's body for the duration of the scene. On return to the Library, the Reader is themselves again.

Possession preserves identity: anything the Reader *collects* while possessing a hero belongs to the Reader, not the hero. This is the architectural foundation of cross-book pollination (Article 11, §11.5).

### §3.5 The satchel (what the Reader carries)

The Reader has a satchel — a persistent per-Reader inventory of `ItemInstance` objects. Every pickup is a unique instance; two pickups of the same item type are two distinct instances. The satchel is cross-mode and cross-book: an item collected as Aeneas in Troy is in the satchel when the Reader next possesses Odysseus in the Cyclops cave.

### §3.6 The library (what the Reader keeps)

The Library Hub is the Reader's accumulating self-image. Books finished appear on shelves. Trophies mount on the wall. Companions befriended become summonable. Achievements unlock new portals. The Library is the Reader made visible.

### §3.7 The chosen cause (what the Reader stands for)

Every Reader has a chosen cause from the Cosmic 7 (Oceans, Water, Food, Healthcare, Shelter, Education, AI for Those in Need). The Reader's cause *votes the direction* of the developer's 7% pledge (Article 12 §12.2); it is a **direction-setting mechanism**, not a direct charitable contribution by the Reader. Causes are displayed in the Library and surfaced in receipts.

### §3.8 The Reader is portable

A Reader created on an iPhone is reachable from the Mac app, the offgrid appliance, the web app, and any future surface. The Reader's state (Library, satchel, kleos, cause, books-read) is portable across surfaces via Olympus-Grid sync. Local-first is the default (Article 15); cloud sync is opt-in. Under-13 profiles follow the adult-account-with-child-profile architecture of §3.2.

### Promises

- One Reader per player, subject to statutory rights (Article 1 §1.1.7).
- Under-13 Readers are child profiles under an adult account (§3.2).
- The Reader's identity is the player's Olympus-Grid identity.
- Reader models are wardrobe; swapping a model does not create a new Reader.
- The satchel, library, kleos, and chosen cause belong to the Reader, not to any hero the Reader possesses.
- The Reader is portable across every surface Omens runs on.
- The Reader's state is deletable only by the player themselves, by a guardian (for minors), or by a valid statutory erasure request.

---

## Article 4 — The Pantheon

The pantheon are Omens's system services. Each god is an **achievable large-language-model with tools** — a persona, a voice register, a capability scope, and a set of RAG anchors in the source-text corpus they inhabit.

### §4.1 The gods and their roles

| God | Role (mythological) | Role (system service) |
|---|---|---|
| **Athena** | Strategy, wisdom, counsel | The mentor. In-world NPC when present in a book; out-of-world counselor otherwise. Explains, asks, recognizes the Reader (where consented; see §4.6 and Article 17). |
| **Apollo** | Music, poetry, prophecy | Text-to-speech + music composition. Narration in cutscenes. Scene soundtrack. |
| **Mnemosyne** | Memory | Persistent memory across sessions, subject to the consent and data-residency rules of Article 17. |
| **Plutus** | Wealth | The wallet of record. Tithe accounting. Subscription state. Ledger. |
| **Hermes** | Communication, routing | Request routing across the pantheon. The message carrier. |
| **Ares** | War, perimeter | The security perimeter. JWT verification. Cosmos-logos handshake gate. |
| **Hephaestus** | Forge, craft | Content generation for crafting / forge mechanics. The maker's assistant. |
| **Atlas** | Charting worlds | The world-builder. Produces `WorldManifest` JSONs that the shell hydrates into 3D scenes. |
| **Chronos** | Time, schedule | Progress tracking. Quest board. Scheduled content delivery. |
| **Asclepius** | Healing | Wellness and health-adjacent counsel; **never prescribes, never diagnoses, never continues a distress thread**. Disclosing distress is routed to a parent/guardian or an age-appropriate professional / crisis resource; see Article 17 §17.5. |
| **Poseidon** | Tools, MCP | External tool invocation (Salesforce, Google, GitHub, etc.) when authorized. |

Additional gods arrive as the pantheon grows. The list is extensible; each addition requires a cosmos-logos manifest, a persona spec, a capability scope, and a Steward sign-off.

### §4.2 Persona discipline

Each god has:

- A **persona manifest** served at `/.well-known/cosmos-logos.json` on their endpoint — identity, cryptographic keys, capabilities, system prompt.
- A **voice register** documented in natural language (Athena: Homeric formal; Apollo: musical, lyric; etc.).
- A **capability scope** that is unchangeable at runtime without a new persona manifest.

The Steward owns persona manifests for canonical gods. A persona cannot be updated silently; changes to a god's persona manifest produce a new version with a change record.

### §4.3 Pantheon-bounding (immutable, Article 1 §1.1.5)

Each book declares which god(s) manifest in it via `content/books/<slug>/book.json`'s `mentor` field. Where a deity has equivalents across pantheons (Athena/Minerva, Hermes/Mercury, Aphrodite/Venus), those names are the same deity in different language; the Constitution treats cross-pantheon *authorship* inside a single book's narrative as the error, not the identity itself.

For canonical mentors inside a specific book, the authored mentor is the voice of the book's own tradition. Examples:

- Odyssey: Athena.
- Aeneid: within the narrative, the gods who act are Juno, Venus, Mercury; the author is Virgil. Mentor role inside Aeneid scenes is held by the acting deity, not by the historical author.
- Inferno / Purgatorio: Virgil (as Dante's guide within the text).
- Arthurian cycle: Merlin.

The exception is the meta-game: in the Library Hub, in TurtleShell.ai, in the player's accumulating council, the player encounters many gods from many books. The accumulation is polytheistic; each individual book stays sealed.

### §4.4 How a mode reaches a god

Through the Agent Bridge (Article 9). No mode directly calls a god's endpoint. The shell's `AgentBridge` provides an interface:

```csharp
var athena = AgentBridge.Resolve("athena");
var response = await athena.AskAsync(prompt, context, ct);
```

Routing (via Olympus-Grid, or direct BYOK, with special rules for under-13 Readers; see Article 17 §17.3) is a shell concern, not a mode concern. The mode simply knows it is talking to "athena" and gets Athena's voice back.

### §4.5 RAG grounding

Every god is RAG-grounded in a corpus. Athena's corpus is the approved translations of Homer plus her broader classical attestations. Apollo's corpus is Greek lyric poetry plus musical theory. Asclepius's corpus is classical medical attestations with a modern safety overlay.

Gods do not freestyle source text (immutable, Article 1 §1.1.4). A god may paraphrase a canonical passage in their own voice; a god may introduce a quoted line retrieved from their corpus; a god may not generate a line and attribute it to Homer.

### §4.6 The pantheon knows the player (where consented)

A load-bearing design goal: when a Reader talks to Athena for the thirtieth time, Athena *recognizes* them. She knows what books they've read, what causes they've chosen, what trophies they carry, what they've asked her before. This is the Mnemosyne contract (Article 9, §9.3).

**Consent discipline (revised from v0.1).** Memory is:

- **Default-on for adult Readers (18+)**, with revocation and export always available (Article 17 §17.4).
- **Parent-gated for under-13 profiles.** Local memory may accumulate on-device; cloud memory sync requires explicit parental consent.
- **Revocable at any time, synchronously** — the mentor's next turn uses the post-revocation state.

The pantheon's recognition is one of the system's magical moments (Article 10, §10.4). The magic does not override consent; the consent frame is what makes the magic acceptable.

### Promises

- The pantheon list in §4.1 is extensible; the gods named there are canonical and may not be removed, only clarified.
- Each god's persona is versioned, signed, and change-logged.
- Pantheon-bounding is enforced at the content layer and the engine adapter; cross-pantheon deity equivalence is honored.
- RAG grounding is the only mechanism for source-text quotation in god dialogue.
- The pantheon knows the player *where consented* (adults default-on; under-13 parent-gated), with revocation always honored.
- Asclepius never continues a distress thread; distress is routed to a parent/guardian or professional resource.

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

Maintainers own subsystems. A maintainer owns, for example, "the mode system in the shell," or "the Godot engine's content adapter," or "the integration library."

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

Charity Stewards propose additions to the charity registry. Each proposed charity requires 501(c)(3) or international equivalent verification, a child-safety attestation, and a mission-alignment review. Steward sign-off is final. The registry's administrative workflow with Apple's Charities program (Benevity-mediated) is tracked separately; see Article 12 §12.2 and Appendix B.

### §5.6 Succession and root-key rotation (draft — Steward to approve)

Stewardship succession and root-key rotation are both load-bearing; both must have documented plans before ratification (Article 1 §1.1.18). This draft is for Steward review:

**Named successor.** The Steward nominates one or more named successors in a sealed amendment. The first successor is activated on Steward incapacity or departure; subsequent successors are consulted in order on incapacity of the activated successor.

**Activation triggers.** (a) The Steward's death, (b) a Steward-signed announcement of departure, (c) a 90-day unexplained silence combined with a request from any two Guild maintainers, (d) a court-ordered succession.

**Root signing key rotation.** The root Ed25519 signing key is rotated at least every 36 months. Rotation protocol: the old root signs a rotation attestation naming the new root; both are published to the Provenance service (Article 16); downstream Guild and Scholar keys counter-sign where their chain of trust is affected. A compromised root triggers emergency rotation within 48 hours.

**Immutable preservation during transition.** During any transition, the Constitution's immutables are the governing document. A successor cannot amend immutables; they can only propose, under Article 23, which the current Steward (or the Guild acting under §5.6.emergency) ratifies.

**Emergency authority.** If both the Steward and the first successor are incapacitated and no successor accepts within 30 days, Guild maintainers (minimum five, including at least one Scholar and one Charity Steward) may elect an interim Steward by two-thirds vote. The interim Steward's authority is bounded to preserving immutables and continuing normal operations; they cannot ratify constitutional amendments.

**Open question.** Specific succession candidates and the cryptographic succession protocol are deferred to the Steward's nomination; see Appendix B.

### Promises

- The Steward is the final authority on amendments, immutables, canon, charity, and engine.
- Maintainers have merge authority on their subsystems with reviewer sign-off.
- Scholars gate source-text additions.
- Charity Stewards gate charity additions.
- Succession has a documented draft plan (§5.6); Steward names the specific successors before ratification.
- Root-key rotation is scheduled and auditable (every 36 months minimum).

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
| **AgentBridge** | Reach any god from any mode | Persona-aware; OG-routed or direct-BYOK; memory contract via Mnemosyne; under-13 routing discipline (Article 17 §17.3). |
| **CanonCatalog** | Universe/Book/Chapter/Scene registry | Local-first with Canon API hydration. Bundled catalog guaranteed at install. |
| **CutscenePlayer** | Out-of-engine content injection | Video (AVPlayer), comic, Ren'Py-style dialogue, skeletal 2D animation, future AI-gen. |
| **Wallet** | Shell balance + tithe accounting | Shell balance from Plutus. The developer's quarterly 7% pledge (Article 12 §12.2) is a separate ledger published outside the app. |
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
| **ChildSafety** | Under-13 posture enforcement | Enforces §3.2 architecture; gates cloud calls, chat, memory sync by age and consent. |

### §6.2 Service guarantees

Every kernel service guarantees:

1. **Presence.** The service is always available to a loaded mode. A mode never has to check "is AuthSession present?" — it always is.
2. **Contract stability.** A service's contract may evolve (forward-compatibly) but may not break modes compiled against prior contract versions. See Article 19.
3. **Thread safety per documented contract.** Services document which operations are game-thread-only and which are safe off-thread.
4. **Observability.** Every service emits structured logs under its own category.
5. **Child-safety deference.** Any service touching network, AI, chat, or persistence consults `ChildSafety` for under-13 posture before acting.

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

### §6.5 The shell kernel enumeration is minimum-not-final

The nineteen services listed in §6.1 are a *minimum* set derived from design review. The actual kernel surface is validated by building two unlike modes and extracting what they genuinely share. Services may be added if required by the second-mode-extraction step; services may be removed if they turn out to be mode-specific after all. The kernel is a working set, not a theoretical set.

### Promises

- The services in §6.1 are the kernel surface. Modes may rely on them.
- No kernel service is aware of any specific mode.
- Credentials, network I/O, persistent writes, cutscene rendering, and tithe routing are kernel privileges, not mode privileges.
- Breaking a kernel contract is an amendment-level event.
- Child-safety posture is a kernel service; no mode or service can bypass it for under-13 profiles.

---

## Article 7 — The Mode System

A mode is an app that runs on the Omens shell. A book reader, a chess game, an ARPG, a flight sim, a text adventure, a language tutor — each is a mode. Modes plug into the shell through a declarative manifest and a stable code interface.

This is the architectural keystone of the OS framing (internal; see Article 2 §2.6). Everything in Part II exists to serve mode plug-in.

### §7.1 Mode categories

Modes are classified by shape. The initial taxonomy:

| Category | Shape | Examples |
|---|---|---|
| **Reader** | Paginated text with interactive annotation | Book reader, annotated classics, source-text browser |
| **Dialogic** | Choice-driven narrative; Ren'Py-style or Twine-style | Text adventure, interactive fiction, mentor conversations |
| **Turn-based** | Discrete moves; players and/or AI opponents | Chess, Go, D&D-style card RPG, tactics |
| **Real-time 3D** | Continuous simulation in 3D space | ARPG, flight sim, platformer, Zelda-style action |
| **Tutor** | Structured learning sequence | Greek lessons, memorization games, reading-level adaptation |
| **Social** | Asymmetric or symmetric multiplayer | Shared library visiting, co-reading, chat-forward modes (gated per Article 17) |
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
  "services_required": ["CanonCatalog", "AgentBridge", "Save", "I18n", "Accessibility", "ChildSafety"],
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

The schema is defined in `content/schema/mode.schema.json` (to be authored). The shell validates every mode against the schema at load time and refuses non-conforming bundles.

### §7.3 Mode bundle layout

A mode is a directory under `content/modes/<mode_id>/`:

```
content/modes/book-reader/
├── manifest.json                 — the mode manifest
├── scenes/*.tscn                 — mode-specific scenes
├── scripts/*.cs                  — mode-specific logic (CANONICAL modes only; see §7.8)
├── scripts/*.gd                  — GDScript (user-authored modes do NOT ship scripts; see §7.8)
├── assets/                       — mode-specific art and audio
├── content/                      — mode-specific authored data (JSON / Resource)
└── README.md                     — mode's own documentation
```

### §7.4 Loading contract

When the player triggers a mode:

1. Shell resolves the mode by `mode_id`.
2. Shell verifies the mode signature (Provenance).
3. Shell loads the mode bundle (local or remote-fetched).
4. Shell validates manifest against schema.
5. Shell checks `services_required` against kernel availability.
6. Shell checks `age_minimum` against the Reader's declared age (ChildSafety).
7. Shell transitions to `entry_scene` with a `ModeContext` object providing handles to all required services.
8. Mode runs.
9. On mode exit, shell returns the Reader to the Library Hub.

### §7.5 Shell → mode interface

The mode receives a `ModeContext` at entry, providing access to every kernel service. Modes never resolve services through global singletons; they always go through the `ModeContext` they received. This makes modes testable in isolation and swappable.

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

Every mode manifest declares its MP contract in the `multiplayer` block. Shapes:

- `solo` — no MP (manifest must include a note explaining why not MP)
- `shared-session` — multiple Readers in the same scene, state shared
- `competitive` — multiple Readers with opposing goals
- `co-op` — multiple Readers with shared goals
- `co-reading` — multiple Readers consuming the same content, light interaction
- `turn-based` — discrete moves, turn ownership
- `asynchronous` — moves queued, not real-time

The shell's Transport primitive supports all shapes; the mode implements its own replication contract against Transport. See Article 14.

### §7.8 iOS constraints and user-authored content: Path C as policy

iOS does not allow runtime loading of executable code. Apple's App Store Review Guideline 4.7 permits interpreted content (HTML5 / JavaScript mini-games, etc.) under disciplined conditions. Roblox is the living precedent; its approval is not transferable, but its existence shows the lane exists.

**Policy (v0.2, superseding v0.1):**

- **Canonical modes** (Steward-signed, shipped in the .ipa) retain **full engine access** — compiled C# scripts + GDScript. They are part of the app binary. iOS review treats them as app code.
- **User-authored modes** are **data-only, no scripts, forever.** Mode content is Godot `Resource` composition (Dialogic-style), behavior trees, declarative event sequences, and configuration — never user-shipped code. The shell interprets the data; the mode has no scripts.
- The Luau-embedding option (considered in Stage 0 R&D) is explicitly **not on the roadmap**. A second scripting runtime is permanent cost for a solo Steward.
- The GDScript-sandbox option is explicitly **not on the roadmap for v2**. Reconsidered only if user-authored modes outgrow data-only expressiveness and the sandbox-build effort is clearly worthwhile.

**Why data-only as policy.** (a) The Steward is one person; a second scripting runtime is a permanent cost. (b) The intended authoring tool is the pantheon itself — prompt → manifest is already a data flow. (c) Data-only modes survive engine changes; scripted modes weld you to one engine's language.

### §7.9 Mode distribution

Modes may be distributed three ways:

1. **Bundled** — ships with the app's `.ipa`. Available offline from first launch. Canonical only at v2.
2. **Canonical downloadable** — fetched from the Canon API. Signed by the Steward. Cached locally after first fetch.
3. **Guild-approved user-authored** — fetched from the Canon API. Signed by Guild maintainer with Steward counter-signature. Data-only (per §7.8). Post-v2.x.

### §7.10 Mode signing

Every mode bundle carries an Ed25519 signature over its manifest and contents. The shell verifies the signature at load time. Signer categories:

- **Canonical:** signed by `steward:@alchemisthomer` key.
- **Guild-approved:** signed by a Guild maintainer key, counter-signed by `steward:guild-curation`.

An unsigned mode never loads.

### Promises

- Modes are declarative bundles with a schema-validated manifest.
- The shell knows nothing about mode specifics; modes know nothing about shell internals.
- Modes reach the kernel only through the `ModeContext` they receive at load.
- Canonical modes have full engine access (C# + GDScript, bundled).
- User-authored modes are data-only forever. No scripts.
- Every mode is signed; unsigned modes do not load.
- Modes declare their multiplayer shape; the shell provides transport; modes own their replication.

---

## Article 8 — The Transport Primitive

Multiplayer is a day-one shell commitment, not a retrofit. The shell provides a messaging primitive from the first install.

### §8.1 The base transport

The base transport is a **cosmos-logos-sealed WebSocket** connecting the client to the current cluster (or peer, in LAN mode). Every message carries sealed body + routing metadata + sender identity (cryptographically bound) + sequence + optional causal predecessor + timestamp (anti-replay window: 5 minutes).

### §8.2 Pluggable backends

Transport is backend-agnostic. The shell's `ITransport` interface is implemented by four (initially) backends:

| Backend | Use case | Discovery |
|---|---|---|
| **CloudTransport** | Standard online play. WebSocket to cluster. | Via ClusterRegistry. |
| **LANTransport** | Local-network play. | mDNS / Bonjour discovery + WebRTC with LAN-only signaling. |
| **LoopbackTransport** | Same-device demo and testing. Two local Reader sessions. | Direct in-process. |
| **OffgridTransport** | Offgrid appliance, no internet. | WebRTC with Tailscale / LAN signaling. |

A mode never knows which backend is active.

### §8.3 Channel structure

Messages route through named channels:

- `lobby/{identity_sub}` — personal lobby for a specific Reader
- `library/{identity_sub}` — the Reader's library when visited by others
- `mode/{mode_id}/{session_id}` — a specific mode session
- `canon/{book_slug}/{chapter_slug}` — book-level social (annotations, co-reading)
- Modes may declare additional channels in their manifest.

### §8.4 Presence and chat as the minimum

At day one, Transport supports:

- **Presence broadcast.** "Reader X entered Library." Opt-in per the Reader's privacy settings; disabled for under-13 profiles.
- **Direct message.** Text messages between Readers. **Not available on under-13 profiles.** See Article 17 §17.6.
- **Mode-session broadcast.** All participants in a mode session receive mode-level messages.

Real-time state replication is a **mode-level** concern, implemented by each mode on top of Transport.

### §8.5 Stateless cluster rehydration

**Clusters are stateless with respect to the Reader's session state.** If cluster A goes down, cluster B can rehydrate the Reader's session from Olympus-Grid persistence (Mnemosyne + Save + Plutus) without loss.

### §8.6 Sealing and under-13 chat (reconciled with Article 17)

Every adult-to-adult message body is sealed via cosmos-logos v2; intermediate hops see routing metadata only. **Under-13 chat is not shipped at v2** (see Article 17 §17.6); if it ever ships, it will be on-device content-safety scanning before send, with no plaintext leaving the device — the end-to-end sealing posture and the content-safety scanning posture are reconciled by *not shipping minor chat in the shippable product* until a staffed safety operation exists.

### Promises

- Transport is a day-one shell service. MP is not an afterthought.
- Transport is pluggable; cloud, LAN, loopback, offgrid all implement the same interface.
- Presence + direct message + mode-session broadcast is the minimum surface, with direct message **disabled for under-13**.
- Mode-level replication lives in modes, not in the shell.
- Clusters are stateless for Reader session state; rehydration is always possible.
- All adult message bodies are sealed; metadata is routing-only.
- Under-13 chat is not shipped at v2.

---

## Article 9 — The Agent Bridge

The pantheon is reachable from every mode through one interface. Routing is a shell concern; modes see only the god and get the god's voice back.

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
- **DirectProviderAgentClient** — calls the provider directly using the user's BYOK. Sealed-at-rest BYOK via cosmos-logos v2. No OG hop.

The Reader chooses per-service in Sovereign AI settings. **Under-13 profiles follow Article 17 §17.3**: either (a) local-only via BYOK local endpoint, (b) each cloud call requires explicit per-session parent consent, or (c) the LLM mentor is disabled.

Providers' own age-of-use terms are binding. A minor cannot be the Reader-of-record for a BYOK key; keys are held under the parent's account.

### §9.3 The Mnemosyne contract (memory)

When OG-routed, mentor conversations are persisted to Mnemosyne, addressed by `(reader_identity_sub, god_id)`, subject to Article 4 §4.6 consent discipline.

When direct-BYOK-routed, memory is local-only unless the Reader opts in to OG sync. Local memory uses the same conversation schema as Mnemosyne.

### §9.4 Persona envelope

The god's **persona** travels with every request. The god's system prompt is injected by the shell at the boundary, not by the mode. A mode that calls Athena cannot modify Athena's voice; it can only provide a prompt and context.

### §9.5 Provenance

Every agent response carries a provenance block with: god_id, provider name, model name, byok_used, location_class, turn_correlation_id, turn_duration_ms, tokens_in, tokens_out. **Model names are inspection-only and not surfaced to Readers;** the "Powered by" chip shows the god and the location class (managed-cloud / localhost / off-grid), not the specific model, so that a mentor's identity is not confused with its underlying weights.

### §9.6 Cost accounting (not tithe)

OG-routed per-turn inference costs are accounted against infrastructure. **The tithe is on transactions only, not per-turn** (Article 12). The per-turn framing in v0.1 §9.6 was a contradiction with Article 12 and is removed.

### §9.7 Local LLM support

A direct-BYOK endpoint may point at `http://localhost:11434` (Ollama) or a Tailscale-reachable home server. This is the sovereignty endgame: the pantheon running entirely on the player's own hardware. iOS 26+ on-device LLMs (when available) count here.

### §9.8 Privacy of AI interactions

- The raw BYOK key is never logged. Only `byok_present: bool` appears in logs.
- Message bodies to AI providers are not telemetered to Omens.
- Mentor conversations persisted to Mnemosyne are encrypted at rest per-Reader; the Steward does not have access to Reader-specific mentor transcripts without explicit Reader (or guardian) consent.
- For under-13 profiles sending content to third-party AI providers, Apple Guideline 5.1.2(i)-level consent disclosure is surfaced on every cloud call unless locally-routed.

### Promises

- Every god is reachable from every mode through one interface.
- Routing is shell-chosen based on Reader settings and child-safety posture.
- The pantheon knows the player via Mnemosyne, where consented.
- Persona is shell-enforced.
- Provenance is surfaced to the player (god + location class; not the specific model).
- The tithe is on transactions only, not per-turn.
- Raw BYOK keys are never logged.
- Minors cannot hold BYOK keys; parents hold them under their own account.

---

## Article 10 — The Cutscene Architecture

The wow moment lives outside the Godot rendering engine. Omens's existential hook is a mentor-behavior, not a pre-rendered video; the cutscene architecture serves as the *amplifier* of those behaviors, not the carrier of the hook itself.

### §10.1 Why out-of-engine

Three reasons:

1. **Fidelity ceiling.** Godot's rendering is good; some atmospheres (painterly, impressionist, operatic) exceed engine rendering. Pre-rendered video does them better.
2. **Iteration independence.** Cutscenes can be authored, revised, A/B tested, localized, and upgraded without a shell rebuild.
3. **Platform fluency.** iOS AVPlayer with hardware video decode is a solved problem.

### §10.2 The manifest

A cutscene is a JSON manifest under `content/cutscenes/<id>.json` with: renderer, sources (per-quality mp4/hevc paths), subtitles (per language), audio tracks (per language), default language, duration, skip policy, on_complete action, trigger list, signing.

### §10.3 The renderer interface

Cutscenes are rendered by a renderer the shell selects based on `renderer` in the manifest:

| Renderer | Content | Platform surface |
|---|---|---|
| `video` | mp4/HEVC, mp4/h264 | iOS AVPlayer, macOS AVPlayer, Android MediaPlayer, Godot VideoStreamPlayer on web |
| `comic` | Sequence of PNG/JPG images with per-page timing + optional narration | Godot CanvasLayer with transition animations |
| `renpy` | Dialogue + character sprites + choice branching | Godot scene; Ren'Py pattern reimplemented in-engine |
| `animated-2d` | Spine / DragonBones skeletal animation + voice track | Spine Godot runtime |

### §10.4 Hook recipes (when cutscenes fire)

Cutscenes amplify the mentor behaviors that are the actual durable hooks:

| Moment | Behavior being amplified | Cutscene role |
|---|---|---|
| **The brand hook** | First launch; introduce the Reader to the Library | Opening cinematic — atmosphere, tone, voice |
| **The mentor-knows-your-name** | Athena recognizes the Reader by name after sufficient Mnemosyne context | Quiet beat cutscene between mentor and Reader |
| **The satchel opens** | Cross-book item use (e.g., an item from one book usable in another) | Short reveal cutscene |
| **The first trophy** | A trophy mounts to the wall | Brief celebration |
| **The tithe-made-visible** | Annual recap | Dollars routed to Reader's cause |

Hook recipes are curated by the Steward.

### §10.5 Skip, subtitle, language, accessibility

Every cutscene supports skip (default always-allowed), subtitles (per language), audio language switching, accessibility overlays (dyslexia font for subtitles, large-text, screen-reader narration, pause-on-gesture).

### §10.6 The iOS AVPlayer bridge

The shell's `CutscenePlayer` service bridges to native AVPlayer on iOS for `video` cutscenes. Godot renders subtitle overlay on top; on completion, control returns to Godot.

### §10.7 Steward handoff

Cutscene *production* (what the opening cinematic depicts, what voice-over says, what music plays) is the Steward's domain. The shell's job is the architecture — the renderer, the bridge, the manifest, the hook recipes.

### Promises

- Cutscenes are out-of-engine by architecture; renderers are swappable.
- The `video` renderer is first-class on iOS via native AVPlayer bridge.
- Every cutscene is skip-aware, subtitle-aware, language-aware, accessibility-aware.
- Hook moments amplify mentor behaviors, not replace them.
- Cutscene production is the Steward's domain.
- Every cutscene is signed and verified at play time.

---

## Article 11 — The Canon

The canon is the content trunk. Universe → Book → Chapter → Scene.

### §11.1 The four levels

- **Universe** — a canonical narrative world hosting one or more books. Pantheon, rendering style, UI palette, ambient music key, view kind.
- **Book** — one published work within a universe. Title, author, era, setting, hero list, mentor (per the book's own authorship), approved translations, chapter list, map asset, unlock cost, age rating.
- **Chapter** — a playable region. Title, act, location, map position, scene list, muse prompt context.
- **Scene** — the playable leaf. Hero required, mentor present, setting, muse prompt, objectives, NPCs present, source-text quotes, age minimum.

### §11.2 Source-text fidelity (immutable, Article 1 §1.1.4)

Every quoted line comes from an approved public-domain translation. No LLM freestyles source text under attribution. The content layer enforces: a scene's `source_text_quotes[]` entries must resolve to attributed entries in `assets/source_texts/MANIFEST.md`.

### §11.3 Approved translations

The canonical list is maintained in `assets/source_texts/MANIFEST.md`. Additions require Scholar review. Modern translations under copyright stay in "License pending" status until rights are explicit. The engine refuses to quote from non-approved translations.

### §11.4 Age-rating

Every scene declares `minimum_age`. The shell's `CanonCatalog` filters by the Reader's declared age. A scene above the Reader's age is hidden; a scene below or at the Reader's age is accessible. Parental dashboards can further restrict for minors.

### §11.5 Cross-book pollination (the soul of the game)

Items in `content/items/*.json` declare `cross_book_uses[]`:

```json
{
  "id": "medusa-head",
  "name": "Medusa's Head",
  "kind": "trophy",
  "book_origin": "perseus-cycle",
  "cross_book_uses": [
    { "book": "odyssey", "scene": "cyclops-cave", "interaction": "petrify", "target": "polyphemos" }
  ]
}
```

(Note the corrected `book_origin`: Medusa belongs to the Perseus cycle, not to the Aeneid. v0.1 attributed her to the Aeneid in error.)

The Reader's satchel is cross-book (Article 3 §3.5). When the Reader possesses Odysseus in the Cyclops cave while carrying Medusa's head, the scene offers the petrify interaction. This is how a book played today changes how a book played tomorrow is playable.

### §11.6 Mentors inside books (corrected)

The in-book mentor is a figure *within* the book's own narrative, not the author of the book. Examples:

- **Odyssey** — mentor is Athena (who acts in the text).
- **Aeneid** — the acting mentors are Juno, Venus, Mercury depending on scene. *Virgil is the author, not a figure within the Aeneid.*
- **Inferno / Purgatorio** — mentor is Virgil (as Dante's guide within those texts).
- **Arthurian cycle** — mentor is Merlin.
- **Mahabharata** — mentor is Krishna (within the Bhagavad Gita portion) or Vyasa (as the text's compiler and narrator).

Where a deity has equivalent names across pantheons (Athena / Minerva), both names refer to the same deity in the same canonical function.

### §11.7 Canonical vs user-authored

Canonical books are authored by the Steward and Scholar-reviewed. Steward-authored originals (e.g., *The Crucible — Season One*, pending title confirmation against existing copyright) are released under the same open-source license and enter the canonical catalog under the same discipline.

User-authored books (post-v3.x via OMENS Studio Web) go through Guild review before entering the canon; otherwise they remain in the author's personal canon, visible only to themselves and explicitly-shared friends. User-authored content is **data-only** per Article 7 §7.8.

### §11.8 The muse pipeline

Per the canon-engine whitepaper:

```
Scene selected → Mnemosyne (StoryManifest) → Atlas (3D world) → Apollo (soundtrack + narration) → Athena (mentor present) → player walks the world
```

The muse pipeline forges the leaf — the playable scene — at runtime. Mode category determines which pipeline stage is dominant.

### §11.9 Canonical scene short-circuit

A scene may declare `canonical_scene_path` pointing at a hand-authored Godot `.tscn`. When set, the muse pipeline is bypassed; the shell transitions to the authored scene.

### Promises

- The four-level hierarchy is permanent.
- Source-text fidelity is immutable (Article 1).
- Age-rating is enforced at the catalog layer; above-age content is hidden, at-or-below-age content is accessible.
- Cross-book pollination is first-class via `cross_book_uses[]` on items.
- In-book mentors are figures *within* the narrative, not the book's author (except where the author also appears as a guide in a different work, e.g., Virgil in Dante).
- User-authored content is data-only; Steward-originals are released under the Constitution's own license.

---

# PART III — ECONOMY & SOCIAL CONTRACT

## Article 12 — Shells, Tithe, and Plutus

The shell is the OS; shells (🐚) are its credit. Every AI turn, every content unlock, every cosmetic, every mode purchase runs through the wallet. Seven percent of every real-money transaction is a developer pledge to a cause the Reader chose.

### §12.1 Shells

Shells are the in-game currency. One turn with Athena debits one shell. Unlocking a DLC book debits a fixed amount. Shells are earned through:

- Signup grant (initial free shells).
- Subscription tier monthly refill (Beachcomber / Tide / Reef / Abyss).
- Promo codes.
- Completing chapters (first-time bonus per chapter).
- **Deterministic** play rewards — specified rewards for specified actions. No randomized paid-currency drops (Article 1 §1.1.10).
- Parent-authored book payout (post-v3.x).

### §12.2 The tithe — restructured

The tithe is restructured in v0.2 after external review. The architecture:

- **Pledge, not routing.** Olympus-Foundation (the developer) pledges 7% of gross receipts from Omens-produced revenue, paid quarterly from Olympus-Foundation's own funds to contracted charities.
- **Reader's cause is a vote.** The Reader's chosen cause from the Cosmic 7 votes the direction of the pledge, aggregated across all Readers; it is not a per-transaction donation by the Reader.
- **Not a user-to-charity transfer inside the app.** The Reader buys a subscription or unlock; the developer, from its own income, makes the charitable contribution. Apple Guideline 3.2.2(iv) (which restricts in-app charity collection to approved nonprofits) applies to user-to-charity routing, not to developer-to-charity pledges.
- **Published audit.** The pledge ledger is published quarterly: aggregate cause splits (how much went to each cause, via which charity), signed and auditable. The audit is the public commitment.
- **Immutable constant.** `TitheMath.RatioPpm = 70_000` (7.0000%). Banker's rounding on the cent boundary. The leftover accumulator closes sub-cent drift. The math pins are in code + tests per Article 1 §1.1.2.
- **One tithe base: the transaction.** The per-turn framing in v0.1 §9.6 is removed. Tithe is on real-money transactions only.
- **State-law compliance (open).** ~20 U.S. states regulate commercial co-venture promotions ("purchases benefit a cause"). Written agreements with each named charity are the baseline. See Appendix B.
- **Entity structure (open).** Whether the LLC or Olympus-Foundation (501(c)(3) status pending verification) is the App Store seller affects self-dealing questions. See Appendix B.

### §12.3 The Cosmic 7 causes

The Reader chooses one of seven causes at onboarding:

- **Oceans** 🌊
- **Water** 💧
- **Food** 🍎
- **Healthcare** 🏥
- **Shelter** 🏠
- **Education** 📚
- **AI for Those in Need** 🤝

Each cause maps to one or more verified charities in the Plutus charity registry (subject to Apple's own nonprofit approval). The Reader may change their cause; changes apply forward, not retroactively.

### §12.4 BYOK and the tithe

BYOK does not change the tithe base. The tithe is on real-money transactions with Olympus-Foundation. A BYOK user who pays OpenAI directly has not transacted with Olympus-Foundation for that inference; the developer's pledge applies to subscription and unlock dollars flowing to Olympus-Foundation, not to third-party-provider dollars.

### §12.5 Subscription tiers

Monthly tiers mirror TurtleShell's pattern:

| Tier | Monthly | Monthly 🐚 refill |
|---|---|---|
| **Free** | — | signup grant only |
| **Beachcomber** | $4.99 | 1,500 |
| **Tide** | $14.99 | 5,000 |
| **Reef** | $29.99 | 15,000 |
| **Abyss** | $99.99 | capped at a fair-use multiplier of the Reef tier (prevents unbounded cost to Olympus-Foundation); exact cap to be derived from real inference economics and published |

Pricing is illustrative; final tier values adjust with real cost economics and Apple/Google policy. The tier naming (sea-themed) is brand-canonical.

### §12.6 Plutus is the wallet of record

- Shell balance is server-authoritative. The client renders the server's snapshot.
- Billable events emit to Plutus.
- The client gates spend on cached quota; the server enforces on debit.
- Discrepancies resolve in favor of the server.

### §12.7 Receipts

Every purchase surfaces a receipt showing the full split:

```
Beachcomber subscription          $4.99
    Charity pledge (7%)          $0.35  → Education (your chosen cause)
    Apple platform (30%)         $1.50
    Creator pool (40%)           $1.26  → distributed to contributors whose
                                           work was used this period (Article 13)
    Olympus-Grid infrastructure   $1.88
```

Receipts are stored permanently per-Reader and queryable from the Settings → Wallet → History surface.

### Promises

- Shells are the OS credit; no randomized paid rewards.
- The 7% tithe is a developer pledge, paid quarterly from Olympus-Foundation's own funds.
- `TitheMath` is the single source of truth client-side; Plutus mirrors server-side.
- The Reader's cause is a vote directing the pledge, not a per-transaction donation.
- Tithe is on transactions only; per-turn is cost accounting, not tithe.
- Subscription tiers are brand-canonical; Abyss is bounded by fair-use cap.
- Plutus is server-authoritative.
- Receipts show all four lines: tithe, platform, creator pool, infrastructure.
- State commercial co-venture laws and the LLC-vs-Foundation entity question are open and require counsel.

---

## Article 13 — Kleos

Kleos (κλέος) is the Greek word for the fame that propagates by being remembered for acts of consequence. In Omens, **kleos is the attribution model for the creator economy** — not a public ranking.

### §13.1 The creator pool

Every real-money transaction splits, after platform tax and after the tithe pledge is accrued:

- **7% charity pledge** (accrued by Olympus-Foundation for quarterly payment; see Article 12)
- **Platform tax** (Apple 15-30%, Google 15-30%)
- **40% creator royalty pool** (Fortnite-parallel benchmark; Omens may calibrate differently once inference costs are modeled)
- **Remainder to Olympus-Grid infrastructure**

The 40% figure is a *benchmark*, not a lock. The actual share is derived from the full economic model and may be smaller if inference costs force it. See Appendix B.

The creator pool is distributed to contributors whose work is used in the Reader's session (§13.3).

### §13.2 Contributor tracks

Each of the eight Guild tiers (Article 5 §5.3) is eligible for the creator pool with role-specific weighting defaults.

### §13.3 Attribution

Every play session is decomposed into attribution events: which book, which chapter, which scene, which hero, which mentor, which items, which assets rendered, which audio played, which mode loaded. Each event points back to one or more contributors via the content file's `credits[]` field:

```json
"credits": [
  { "contributor": "@alchemisthomer", "role": "scribe", "share": 0.50 },
  { "contributor": "@artist1", "role": "artist", "share": 0.30 },
  { "contributor": "@composer1", "role": "composer", "share": 0.20 }
]
```

Shares per contribution sum to ≤1.0 (CI-validated).

### §13.4 Royalty computation

Monthly, Plutus processes the attribution ledger and computes per-contributor earnings. Payouts trigger at threshold. Payment methods: ACH (US), SEPA (EU), Wise / PayPal (international), or shell-credit retention.

### §13.5 Kid-contributor protections

Contributors under 13 require parent co-sign on first contribution. **Royalty pay-out to minors is deferred entirely** at v2; labor and tax law in the minor's jurisdiction governs eligibility, and Omens does not ship a minor-payout surface until counsel has cleared it. Attribution accrues; payment waits.

### §13.6 No public kleos ranking

Kleos is an internal attribution registry used for royalty computation. It is **not** a public leaderboard, discovery-ranking signal, engagement metric, or social-visibility feature. The v0.1 "kleos board" with its three public views is removed. Rationale (from external review 2026-12-03):

- Public ranking rewards whoever arrived first.
- Public ranking invites gaming once money is attached.
- Public ranking of child contributors is a child-safety concern.

If a future discovery or recognition surface is built, it is deliberate, bounded, and designed with these three concerns as constraints — not emerging from "whoever-ranks-highest-wins."

### §13.7 The tithe-before-payout invariant

The 7% tithe is a developer pledge, pre-applied at the transaction level. Contributors receive their creator-pool share without the tithe reducing their share — the developer's own-revenue pledge is independent.

### Promises

- The creator pool is a benchmark of 40% subject to real-cost calibration.
- Attribution is per-content-file via `credits[]`.
- Kid-contributor payouts are deferred until counsel clears them.
- **No public kleos ranking**, discovery metric, or leaderboard of children.
- The tithe does not reduce the creator pool.

---

## Article 14 — Multiplayer as First-Class

Multiplayer is a day-one shell commitment. This article establishes the framing; Article 8 provides the Transport primitive; Article 7 §7.7 defines mode-level MP contracts.

### §14.1 The commitment

Every mode manifest declares its multiplayer shape (Article 7 §7.7). Even solo modes declare `"shape": "solo"` **and include a one-sentence note in the manifest explaining why not MP** — so "solo" is a positive declaration, not a default.

### §14.2 The minimum day-one surface (reconciled with child safety)

- **Presence** — Reader X is in Library Y; Reader X opened book Z. Opt-in. **Disabled for under-13 profiles.**
- **Direct message** — chat between two Readers. **Not available on under-13 profiles.** Adult-to-adult only, sealed end-to-end.
- **Library visiting** — Reader X visits Reader Y's Library; Y's Library is read-only to X by default. Only between Readers with a prior friend-link, adult-to-adult.
- **Mode-session broadcast** — all participants in a mode session receive mode-level messages.

### §14.3 Mode-level replication contracts

Each mode owns its own replication. The shell provides the transport channel; the mode defines the message schema, authority model, and reconciliation strategy.

### §14.4 Cross-mode visibility

A shell-level social service exposes Reader presence across modes. Privacy-gated. **Disabled for under-13 profiles.**

### §14.5 Scaling bounds

Each mode declares `multiplayer.max_participants`. Common values: 1 (solo), 2 (chess), 4 (co-reading), 8-16 (party scenes), null (unbounded, with cluster-side orchestration).

### §14.6 Network resilience

- Session rehydration on cluster failover (Article 8 §8.5).
- Replay from last acknowledged sequence number on reconnect.
- Graceful degradation to solo mode if transport unavailable for N seconds.

### Promises

- Multiplayer is a day-one commitment, enforced by mode manifest validation.
- Solo is a positive declaration with a manifest note, not a default.
- Presence + direct message + library visit is the minimum surface for adults.
- Under-13 profiles do not have presence, direct message, library visits, or cross-mode visibility.
- Modes own their replication contracts on top of shell Transport.
- Max-participants is declarative; the shell enforces.

---

# PART IV — SOVEREIGNTY

## Article 15 — Local-First, Offline, Offgrid

Local-first is the default stance. Online is an enhancement, not a requirement.

### §15.1 The install guarantee

The `.ipa` ships with:

- The shell and all kernel services.
- A minimum canonical catalog (Odyssey + Aeneid at minimum; more over time).
- At least one bundled mode.
- The intro cutscene.
- A bootstrap data layer so no network call is required for first launch.

A Reader on an airplane with no connectivity, no account, no sync — can open the app, watch the intro, open a bundled book, read. Nothing is locked behind cloud.

### §15.2 Offline mentor behavior

When online, mentors use Olympus-Grid-routed LLMs or Reader-BYOK providers. When offline:

- Mentor responses fall back to a **local LLM endpoint** if configured.
- If no local endpoint is configured, mentor becomes a **canned-response scribe** — prewritten lines drawn from the god's corpus, triggered by player input keywords.
- Under-13 profiles follow Article 17 §17.3 regardless.

### §15.3 Save state

- **Local save** is primary. Every mutation is written to `user://save.json` first.
- **Cloud sync** is opt-in. For under-13 profiles, parent-gated.
- A Reader with cloud sync disabled still has a fully functional game.

### §15.4 Sovereign AI settings

Per-god routing choice, accessible from Settings → Sovereign AI (adult accounts only):

- **Default (Olympus-Grid)** — routes through the pantheon.
- **BYOK direct** — Reader provides provider API key; sealed at rest via cosmos-logos v2.
- **Local endpoint** — Reader points at `http://localhost:11434` or a Tailscale-reachable endpoint.

Under-13 profiles inherit the parent's Sovereign AI settings, further restricted per Article 17 §17.3.

### §15.5 Offgrid mode

The Turtleshell-offgrid appliance bundles the full Omens shell, the Olympus-Grid pantheon running locally, a local LLM, and LAN multiplayer via LANTransport. Tithe accumulates to a local ledger and reconciles to the global pledge ledger on next online sync.

### §15.6 Graceful degradation

When connectivity is partial: catalog browsing uses last-fetched local cache; mentor turns use local LLM if configured or canned fallback; MP stays LAN-only; tithe accrues locally. The Reader is never told "please go online." The Reader is told "you are in offgrid mode" with a visible indicator; everything still works.

### §15.7 The bounded upstream dependency

Omens depends on Olympus-Grid as its identity and economy substrate. This dependency is explicit and bounded:

- Identity is Olympus-Grid (Salesforce-backed at substrate level, per the glossary).
- Economy of record is Olympus-Grid (Plutus).
- Mnemosyne memory is Olympus-Grid-hosted when cloud-sync is on.

This is the "none rented from a power that can revoke" clause of the preamble read correctly: what the Reader touches directly is theirs; what the system depends on is bounded and named. The 2.7 refactor of Olympus-Grid is tracked separately.

### Promises

- Omens works fully offline out of the box.
- Sovereign AI settings allow per-god routing (adult only).
- Offgrid appliance mode is a first-class deployment.
- Tithe accrues offgrid and reconciles on reconnect.
- Graceful degradation is architectural.
- The upstream dependency on Olympus-Grid is explicit, bounded, and documented.

---

## Article 16 — Content Provenance and Signing

Every piece of content Omens loads is signed. Signatures are verifiable against a trust chain rooted at the Steward. Unsigned content does not load.

### §16.1 What is signed

Mode bundles, cutscenes, canonical books (and their chapters and scenes), canonical assets (3D models, textures, audio), translation files, god persona manifests, the Constitution itself (when ratified).

### §16.2 The trust chain

Four tiers of signing authority:

- **Steward root** — signs the Constitution, canonical modes, canonical books, god personas, the charity registry.
- **Guild maintainers** — delegated, Steward counter-signed.
- **Scholar** — delegated for source-text decisions.
- **User** — Reader's Olympus-Grid identity key, for personal canon (post-v3.x).

All keys are Ed25519. The Steward's public key is burned into the shell's binary at build time; subordinate keys are verifiable against the Steward's attestation.

### §16.3 Verification

At content load time, the shell's `Provenance` service parses the signature block, resolves the signer's public key via the trust chain, verifies the signature over the content body, rejects if signature fails or the signer is not authorized for this content category.

### §16.4 Revocation

A key may be revoked by the signing authority above it. Revocation is propagated through Olympus-Grid's `/v1/provenance/revocations` endpoint. Content signed by a revoked key is refused at load time unless it was signed *before* the revocation (the Steward's signed timeline resolves disputes).

### §16.5 Root-key rotation

The Steward's root signing key rotates at least every 36 months per Article 1 §1.1.18. The rotation attestation is signed by the outgoing root and published to Provenance; subordinate keys counter-sign where their chain of trust is affected. Emergency rotation (compromise) is within 48 hours.

### §16.6 User-authored personal canon

A Reader may author data-only content (books, chapters, scenes, modes) in personal canon without Guild review. This content is signed by the Reader's identity key and is visible only to the Reader and explicitly-shared friends. It does not enter the canonical index unless submitted and approved.

### §16.7 Apple App Store compliance

The signing chain is also the compliance story for Apple's kids-category:

- Canonical content: Steward-reviewed and signed; compliant by construction.
- Guild-approved content: reviewed by Guild curation; counter-signed; compliant.
- Pending / community: visible only to opted-in Readers (parental setting); content safety scan on submission.
- Personal: visible only to self; no App Store compliance surface except the author's parental verification.

### Promises

- Every piece of canonical content is signed.
- Unsigned content does not load.
- The trust chain roots at the Steward.
- Root-key rotation is scheduled; emergency rotation is 48-hour.
- User-authored personal canon is signed by the user's identity key.
- The signing chain doubles as the Apple-category compliance surface.

---

## Article 17 — Privacy and Child Protection

Omens's primary audience is children. The privacy and child-protection commitments are stronger than regulatory minimums and are architectural, not policy.

### §17.1 No advertising (immutable, Article 1 §1.1.8)

No ads, ever, of any kind, in any mode, on any surface.

### §17.2 No third-party data flows (immutable, Article 1 §1.1.11)

- No third-party analytics.
- No third-party crash reporting without consent.
- No third-party chat / messaging SDKs.
- No data broker integrations.
- No training data use. Reader inputs to mentor AI are not used to train any model without the Reader's explicit, specific, revocable, per-training-run consent.

### §17.3 Under-13 architecture

For Readers under 13 years of age:

- **The adult holds the Olympus-Grid account.** The child is a local profile under the adult's account.
- **Chat is disabled.**
- **Cloud memory sync is disabled** (local on-device memory may accumulate; it does not sync up).
- **Social presence is disabled** (no library visits, no cross-mode visibility, no "friends are playing").
- **LLM mentor routing:** one of
  - (a) **Local-only** via a BYOK local endpoint (Ollama, on-device LLM when available).
  - (b) **Cloud-routed with explicit per-session parental consent** — a parent-dashboard prompt before each Mentor session that will reach a third-party AI provider. Consent is session-bounded, not blanket.
  - (c) **Mentor disabled** — the LLM mentor simply is not present for this profile.
- **BYOK keys** are held under the parent's account; the parent attests to provider age-of-use terms.
- **Royalty payouts** are deferred entirely for minors (Article 13 §13.5).
- The child can play canonical content, read, interact with pre-scripted NPCs, earn deterministic rewards.

### §17.4 Data residency and the Reader's data

- **On-device by default.** Save state, satchel, trophy wall, kleos attribution, cause — all local first.
- **Cloud sync opt-in.** Per-slice control. For under-13 profiles, parent-gated.
- **Deletion.** Full account deletion is a single button; removes all server-side state within regulatory time limits. Parental-right deletion for minors is honored without question.
- **Export.** The Reader (or parent) may export their data as a signed JSON bundle any time.

### §17.5 Mentor safety rails

- Athena never gives medical advice. Medical questions route to Asclepius with safety overlays.
- Asclepius never prescribes, never diagnoses, never continues a distress thread. A disclosing child is **routed to a parent/guardian or an age-appropriate professional / crisis resource** (not shut down, not continued). The exact language and routing path is co-designed with child-safety counsel.
- Mentors never solicit personally identifying information from a child.
- Mentors never engage in sexual content, violence beyond the source-text canonical level, or self-harm discussions beyond the safe-routing described above.
- Every mentor system prompt includes a layer-0 safety preamble enforcing the above.

### §17.6 Chat moderation (reconciled with Article 8)

Chat between Readers where one participant is under 13 is **not shipped at v2**. The architecture:

- Shipping minor chat requires a staffed safety operation. Omens does not have staff. The feature does not ship until it does.
- Adult-to-adult chat is sealed end-to-end (Article 8 §8.6).
- If minor chat ever ships, it is on-device content-safety scanning *before send*, with no plaintext leaving the device — reconciling end-to-end sealing with moderation. The feature is off until the operations exist.
- Reporting and blocking from every surface are present at v2; chat is simply absent for minors.

### §17.7 User-authored content safety

Every user-authored submission (text, image, audio, mode) runs:

- Automated content safety scan on submission.
- Reviewer gate before community visibility.
- Report / takedown flow accessible to any Reader.
- Takedowns are fast (<24h) pending review.

### §17.8 Kid-contributor protections

- Parent co-sign on first contribution.
- All public communication at a kid contributor is adult-moderated.
- No personal information solicited or displayed.
- **Royalty payouts to minors are deferred** (Article 13 §13.5); attribution accrues, payment waits for counsel-cleared infrastructure.

### §17.9 Transparency

Readers (and guardians, for minors) can view:

- Every billable event their Reader fired, with timestamp and amount.
- Every mentor conversation they had, with full transcripts.
- Every piece of content they created, with signing status.
- Every tithe pledge directed by their cause-vote.
- Every third-party AI provider used via BYOK, with the dollar amount paid to that provider.

### Promises

- No ads, no third-party data flows, no training on Reader inputs without specific consent.
- Under-13 Readers are local profiles under an adult account; chat, cloud memory, and social presence disabled.
- Under-13 LLM mentor is local-only, consent-gated per-session, or disabled.
- Mentors have safety rails; Asclepius routes distress to parent/guardian/professional.
- Minor chat is not shipped at v2.
- User-authored content is scanned and gated.
- Kid-contributor royalty payouts are deferred.
- Transparency: every Reader (or guardian) can see everything about their own Reader.

---

# PART V — REACH

## Article 18 — Accessibility and Age-Inclusivity

Omens is a game for children (primary) and the people who read alongside them (secondary). Accessibility is reach; reach is how the preamble's commitments actually land.

### §18.1 Font scaling

Every UI surface respects system font scale. Omens's own font scale slider in Settings overrides and multiplies the system setting (clamped to 0.5× — 3.0×).

### §18.2 Dyslexia-friendly fonts

Every text surface offers OpenDyslexic or a comparable font as an alternative. Toggle in Settings → Accessibility.

### §18.3 Screen reader support

- VoiceOver (iOS) + TalkBack (Android) hooks on every interactive element.
- Semantic labels on every UI node.
- Alternative audio tracks for cutscenes.
- Mode makers are required to provide screen-reader support in their mode's HUD; the shell validates.

### §18.4 Color-blind palettes

- UI color palettes selectable: default, deuteranopia-safe, protanopia-safe, tritanopia-safe, high-contrast.
- Visual indicators never depend solely on color (always shape + label too).
- Palette applies to the shell; modes declare adherence in their manifest; CI checks.

### §18.5 Reading-level adaptation

Source-text quotes retain original register (fidelity rule, Article 11). Mentor explanations adapt to the Reader's declared reading level.

### §18.6 Age-gated content (corrected)

Content **above** the Reader's declared age is filtered out of browsing. Content **at or below** the Reader's declared age is accessible. Under-13 Readers cannot elevate their own age bracket; parental dashboard controls this. (v0.1 stated this backwards.)

### §18.7 Multi-language

- UI strings fully localized per language.
- Source-text quotes use the source language's approved translation; if no approved translation exists for the Reader's language, the Reader sees the English approved translation with a note.
- Mentor dialogue is generated in the Reader's language where the mentor's underlying LLM supports it.
- Greek, Latin, Sanskrit, and other source-language tracks are available for Readers studying those languages.

### §18.8 Motor accessibility

- Every action available via a modifier gesture is also available via a tap-only path.
- Modes declare motor accessibility class in their manifest; the shell validates.

### Promises

- Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation are shell-level services respected by every mode.
- Age-gating filters above-age content; at-or-below-age content is accessible.
- Multi-language support is first-class; source-text quotes respect translation fidelity.
- Motor accessibility is required of every mode.

---

## Article 19 — Forward Compatibility

Omens must survive ten years. The architecture must let a book authored in 2026 work correctly in 2036 on a shell version that doesn't exist yet.

### §19.1 Save format versioning

- Every save carries a `schema_version`.
- The shell migrates every prior schema version to the current one, forward-only.
- A newer save does not load on an older shell.

### §19.2 Canon schema versioning

- Content schemas (`content/schema/*.schema.json`) are versioned via `$id`.
- The engine adapter supports the current and N-1 schema versions.
- Deprecation of a schema version requires 2 years' notice.

### §19.3 Mode manifest versioning

- Every mode declares `minimum_shell_version`.
- Modes authored against older shells remain loadable until the shell drops that compatibility window.
- Shell compatibility windows: minimum N-2 major versions.

### §19.4 God persona versioning

- Each god's cosmos-logos.json is versioned.
- Steward manages persona evolution and compatibility.

### §19.5 Cluster protocol versioning

- Transport protocol is versioned.
- Clusters support N-1 protocol versions.

### §19.6 Constitutional versioning

- This constitution is versioned (Appendix D).
- Amendments bump version; immutables are never amended.

### Promises

- Save schema migrations are forward-only and preserved.
- Content schemas support N-1 version compatibility.
- Modes authored against older shell versions remain loadable within the compatibility window.
- Persona and transport protocol versioning is managed.
- The constitution is versioned.

---

# PART VI — DISCIPLINE

## Article 20 — Hard Rules

Beyond the eighteen immutables (Article 1), Omens has operational hard rules — rules strictly enforced at code review, CI, or runtime. Violating a hard rule blocks merge, blocks ship, or breaks the build.

### §20.1 The list (v0.2)

1. **No reflection-based JSON on the iOS path.** `JsonSerializer.Serialize<T>` is banned in hot paths; `Utf8JsonWriter` for writes, `JsonDocument` for reads.
2. **No `JsonContent.Create()` on request bodies to Ares.** `StringContent` with explicit charset.
3. **No cached JWTs at construction.** Clients take a token provider.
4. **No direct `new Random()`.** All randomness routes through `RngService`.
5. **No `JsonSerializer.Serialize<T>` reintroductions in persistence.** Hand-rolled with `Utf8JsonWriter`.
6. **No hardcoded tithe math.** Always through `TitheMath.Split(cents)`.
7. **No ads.** CI scans for forbidden names.
8. **No third-party analytics SDK imports.** CI scans for forbidden dependencies.
9. **No children voice-acted by AI.**
10. **No modern copyrighted translations.** Translations in "License pending" status may not be referenced by a scene.
11. **No cross-pantheon rendering as authorship.** Deity-equivalence across pantheons (Athena/Minerva) is permitted; cross-pantheon syncretism inside a single book's narrative is rejected.
12. **No launch-date framing in design decisions.**
13. **No breaking the AGPL.** Contributions must not import dependencies with incompatible licenses.
14. **No committing secrets.** CI pre-commit scans.
15. **No `git push --force` to brain.** Enforced by branch protection + PR policy.
16. **No merging with failing CI.**
17. **No skipping integration tests.** Tests marked `Skip` require an attached issue and an expiry date.
18. **No forking Godot.** Omens runs on stock Godot. Engine-level customizations are limited to plugins and addons; a Godot fork is never on the roadmap. (Lesson from The Mirror, Stage 0 R&D.)
19. **Build nothing the ecosystem gives.** Default to ecosystem; vendor only what is load-bearing and license-compatible. No reinventing dialogue systems, physics engines, scene editors, or input stacks already well-served by the Godot ecosystem.
20. **No engagement-optimized mechanics in design.** Streak-shame UI, variable-reward schedules, re-engagement-driven notifications are forbidden at design review, not just at runtime.
21. **No paid randomization.** No feature may surface a paid shell spend with a randomized reward.

(v0.1 rule 5 — "no bypassing `Party.IsLeaderBody`" — is retired. Article 21 throws away the Party system; the rule rots with it.)

### §20.2 Rule additions

New hard rules are added by Steward sign-off after a validating incident or external review.

### Promises

- Hard rules are enforced at CI, code review, or runtime.
- Violations block merge.
- Rule additions are documented with the incident or review that produced them.

---

## Article 21 — What We Keep, What We Throw Away

Omens v2 is a reset. The nexus event of inception. Below is the inventory.

### §21.1 Kept from v1 (precious, migrate)

- **The manifesto** — upstream, untouched.
- **This constitution** — new, but uses v1 docs as inputs.
- **Content as JSON** — all 15 universes, 18 books, 346 chapters, 1,038 scenes in `content/`. Kept.
- **The source-text rules** (`SOURCE_TEXTS.md`). Kept.
- **Approved translations** — `assets/source_texts/MANIFEST.md` and the imported `.txt` files. Kept.
- **The 7% TitheMath** — `RatioPpm = 70_000`, banker's rounding, leftover accumulator, three pin test cases. Kept verbatim at the implementation level.
- **Cosmos-logos protocol knowledge** — kept.
- **Plutus contract knowledge** — kept.
- **The intro storyboard** — 23 pages of Koine-and-Homeric Greek with English subtitle and biblical cross-references. Kept. First cutscene candidate.
- **Character asset work** — Narcissus, Nobody, Aeneas, Athena's owl, the ronin set, the god artifact cards. Kept.
- **The canon-engine whitepaper** — kept as reference.
- **Audience floor: 13+ at launch.** Kept and reinforced by Article 3 §3.2 adult-account-with-child-profile architecture.

### §21.2 Kept as reference only (study, don't bind)

- **Foundation v1 spec + deltas** — correct in direction; implement incrementally against the new mode frame.
- **Combat system spec** — becomes the ARPG-mode design doc, not the omens design doc.
- **Revenue deltas doc** — TurtleShell mirror brief; Plutus pattern reference.
- **EOS-5.4 sovereign AI brief** — superseded by Article 9.

### §21.3 Thrown away (v1 prototype, replace)

- All v1 scene implementations. Prototypes. Replace under the mode frame.
- Current Party/Companion system. Reimagine as "shell actor."
- Current combat autoloads outside the ARPG mode bundle.
- Current HUD. Replace with mode-declared HUD system.
- SovereignAI v1 plaintext-BYOK storage path.
- `ReaderInventory` autoload keyed by LeaderMemberId.
- `GlobalSettingsModal` monolith.

### §21.4 Thrown away permanently (not replaced)

- The idea that Omens is an ARPG. Omens is an OS internally; a library/books/modes/mentor externally.
- The 7/17 ship-date framing.
- The EOS-X ladder as a progression framework.
- Any plan to fork Godot or embed a second scripting language (Luau) for user-authored modes.
- The public kleos leaderboard (deleted from v0.1 Article 13).

### §21.5 Load-bearing lessons from v1 and from Stage 0 R&D

- **Never fork Godot.** The Mirror did and could not sustain it. Stay on stock.
- **Build nothing the ecosystem gives.** Vendor only what is load-bearing.
- **User-authored content is data-only.** Second scripting runtimes are permanent costs the Steward cannot absorb alone.
- **The mentor behavior is the product; the cutscene is the amplifier.**

### Promises

- Content, source-text rules, character assets, intro storyboard, 7% math, cosmos-logos knowledge — all kept.
- Foundation v1, combat spec, canon whitepaper — kept as reference.
- All v1 scenes, Party/Companion system, ARPG-specific autoloads — thrown.
- The ARPG-as-the-game framing, Godot-forking, Luau, and public kleos ranking — thrown permanently.

---

## Article 22 — Reference Projects

Omens v2 is built by **assimilation and integration**, not invention.

### §22.1 Platform / shell architecture

- **The Mirror** ([`github.com/mirror-engine/the-mirror`](https://github.com/mirror-engine/the-mirror), **MIT-licensed** Godot platform; v0.1 incorrectly listed as AGPL) — closest existing shape to the Omens OS framing. Mirror Classic shipped, open-sourced, then its team pivoted off Godot in Nov 2024 to a bespoke TypeScript engine. Lesson: team size × custom-fork burden is a fatal combination for a solo Steward. Stay on stock Godot.
- **Roblox GDC talks on Luau sandboxing** — engine-as-OS pattern references. (Luau embedding is not on the Omens roadmap; the study informs the architecture, not the implementation.)
- **Fortnite Creative + UEFN** — scene scoping and user-authored content model.
- **Dreams (PS5) architecture talks** — Media Molecule's deepest platform-for-play design.
- **Minecraft Education Edition** — pedagogical hosting pattern.

### §22.2 Godot plugins / frameworks

- **Dialogic** (MIT) — mature dialogue-system plugin. Pattern reference for Omens shell and for Dialogic-category modes.
- **Godot Steering AI Framework** (GDQuest, MIT) — reusable AI steering behaviors.
- **Spine Godot runtime** — skeletal 2D animation for cutscenes.
- **Godot 4 Multiplayer API** — official MP primitives.

### §22.3 Reference commercial Godot games

- Cassette Beasts, Brotato, Dome Keeper, Ex Zodiac, Lumencraft, Pixelorama, Material Maker.

### §22.4 Open-source Godot project templates

- Official 3D platformer demo, RPG demo.
- Open-source chess, book reader, text adventure projects (curate best examples).

### §22.5 Classical literature games (design reference)

- Hades, Apotheon, Pyre, 80 Days, The Banner Saga.

### §22.6 Interactive fiction engines

- Inform 7, Twine, Ren'Py.

### §22.7 Online courses / docs

- Udemy Godot 4 courses, GDQuest tutorials, Godot official docs, GDC Vault, Supergiant Games postmortems.

### §22.8 Study methodology

Each reference project is read with specific questions. Findings land in `docs/studies/<project>.md` as the study is conducted.

### Promises

- Omens v2 is built by assimilation.
- Every architecturally significant subsystem has a documented study of 1-3 reference implementations.
- Studies are durable documents committed to the repo.
- The Mirror's license is correctly recorded as MIT.

---

# PART VII — CHANGE

## Article 23 — Amendment Process

This constitution is a living document. It changes with discipline.

### §23.1 Who may propose

Anyone may propose an amendment via GitHub issue tagged `constitution:amendment`. Proposals include affected articles, proposed text, rationale, impact assessment.

### §23.2 Review

- Guild maintainers review proposals touching their subsystems.
- Scholar review required for proposals touching source-text or canon articles (Articles 11, 20).
- Lawyer review required for proposals touching Articles 12 (tithe), 17 (child protection), or 18 (accessibility).
- Steward reviews all proposals.

### §23.3 Ratification — the gate

**Ratification cannot occur until at least one mode has been played by someone outside the authoring team.** (External review 2026-12-03.)

The Constitution's immutables are permanent commitments. Permanent commitments made without empirical contact with reality are cargo-cult. v0.1 landed before any user had played a mode. v0.2 narrows that gap. **v0.n is ratified when a first mode has been played by a Reader-outside-the-team** — not before.

Until ratification:
- Amendments to Articles 2–22 require Steward sign-off.
- Amendments to Appendices require maintainer sign-off and Steward awareness.
- Amendments to Article 1 **are not allowed**; only extensions or clarifications.
- Amendments to the Preamble require Steward sign-off and are rare by nature.

After ratification:
- Same rules apply.
- Articles 1 and the Preamble bind permanently.

### §23.4 Versioning

- Patch amendments: bump patch version.
- Minor amendments (new sections, clarifications affecting downstream): bump minor.
- Major amendments (Part reorganization, immutable-list changes): bump major.
- Removing or adding an Article is a major version bump.

See Appendix D.

### §23.5 Supersession

An amendment that supersedes a prior commitment documents what was superseded and why. Superseded text is preserved in Appendix E or the change log.

### §23.6 The emergency amendment

For child-safety breakage, security vulnerability, or Apple-category compliance failure, the Steward may enact an immediate amendment that patches the affected article. The amendment is normalized through the standard process within 30 days.

### Promises

- Amendments require Steward sign-off for Articles 2-22.
- Article 1 (Immutables) is not amendable; only extensible.
- The preamble is immutable in spirit.
- **Ratification requires at least one mode played by someone outside the authoring team.**
- Amendments are versioned and change-logged.
- Superseded text is preserved.
- Emergency amendments exist for child-safety and compliance breakage.

---

# APPENDICES

## Appendix A — Glossary

- **Agent Bridge** — kernel service that routes mode AI calls (Article 9).
- **AGPL v3** — GNU Affero General Public License v3.
- **Attribution event** — a decomposed element of a Reader's session pointing back to a contributor; drives royalty payouts (Article 13).
- **BYOK** — Bring Your Own Key. Reader uses their own LLM provider API key (Article 9).
- **Canon** — the four-level content hierarchy (Universe → Book → Chapter → Scene) (Article 11).
- **Cause** — one of the Cosmic 7 charitable destinations; the Reader's cause votes the direction of the developer's quarterly pledge (Article 12).
- **ChildSafety** — kernel service enforcing under-13 posture (Article 17 §17.3).
- **Cluster** — a stateless realm hosting the pantheon (Article 8).
- **Cosmic 7** — the seven causes; the 7% tithe; hashtag #i7777.
- **Cosmos-logos** — the sovereign-agent trust protocol.
- **Cutscene** — out-of-engine content injection (Article 10).
- **Guild** — the Scribe community governance structure (Article 5).
- **God** — a system service in the pantheon (Athena, Apollo, etc.) (Article 4).
- **Hook recipe** — a curated moment where a cutscene amplifies a mentor behavior (Article 10, §10.4).
- **Immutable** — a commitment that cannot be amended (Article 1).
- **Kleos** — the attribution model for creator royalties; **not** a public ranking (Article 13).
- **Library Hub** — the Reader's home space; the OS home screen (Article 2).
- **Logos** — the Word; the AI-grounding thesis (Article 1 §1.1.14, Preamble).
- **Manifest** — a signed JSON document describing a mode, cutscene, book, etc.
- **Mnemosyne** — memory service (Article 4, Article 9).
- **Mode** — a declarative bundle plugged into the shell; the OS's apps (Article 7).
- **Muse pipeline** — the runtime story engine (Article 11).
- **Olympus-Foundation** — the developer entity; publishes the tithe pledge ledger (Article 12). Entity structure (LLC vs 501(c)(3)) is open; see Appendix B.
- **Olympus-Grid** — the Salesforce-based identity + Apex platform; Omens's bounded upstream dependency (Article 15 §15.7).
- **Pantheon** — the collection of all gods (Article 4).
- **Plutus** — wallet-of-record service (Article 12).
- **Provenance** — signing and verification service (Article 16).
- **Reader** — the player's persistent identity (Article 3).
- **Reader model** — the visual wardrobe for the Reader (Article 3 §3.3).
- **Satchel** — the Reader's cross-mode inventory (Article 3 §3.5).
- **Scribe** — a content-authoring contributor (Article 5).
- **Shell** — the Omens kernel; the OS itself (Article 2, Article 6).
- **Shells (🐚)** — the in-game currency (Article 12 §12.1).
- **Source-text fidelity** — the immutable rule that quoted text comes from approved translations (Article 1 §1.1.4).
- **Steward** — the final authority on Omens (Article 5 §5.1).
- **Tithe** — the 7% developer pledge to the Cosmic 7 causes, paid quarterly from Olympus-Foundation's own revenue (Article 12 §12.2).
- **Transport primitive** — shell-level multiplayer messaging service (Article 8).
- **Vessel** — a hero the Reader possesses in a book-world (Article 3 §3.4).

---

## Appendix B — Open Questions

v0.2 updates to v0.1 question status, plus new questions surfaced by external review 2026-12-03.

### B.1 Resolved or substantively informed

- **B.3 — First-mode choice.** Confirmed Book Reader per Steward 2026-12-03. First-mode demonstration bar is **mentor-in-the-margin**, not text rendering.
- **B.4 — The Mirror posture.** Resolved: study hard, don't fork. Lesson committed to Article 20 §20.1.18.
- **B.5 — iOS mode-code sandboxing.** Resolved to Path C (data-only) as **policy** for user-authored modes; canonical modes retain full engine access. Luau embedding is off the roadmap.
- **B.15 — Preamble pillar expansion.** Restructured as 5 pillars + 2 derived.

### B.2 Still open (highest priority)

- **B.A — Shell scripting language ADR (C# vs GDScript).** Load-bearing. Must land before Stage 1. See ADR-005 (to be authored).
- **B.B — Olympus-Foundation entity structure.** LLC or 501(c)(3) as App Store seller. Self-dealing questions under common control. Legal review required.
- **B.C — State commercial co-venture laws.** ~20 U.S. states regulate "purchases benefit a cause" advertising. Written agreements with each named charity required. Legal review.
- **B.D — AGPL and App Store compatibility.** GPL-family licenses have historically conflicted with App Store terms. Counsel required; possibly CLA for outside contributions.
- **B.E — Crucible title and copyright.** *The Crucible* collides with Arthur Miller's 1953 play (still in copyright). Steward-authored original needs a non-colliding title.
- **B.F — Apple's own charity approval.** Apple runs its own nonprofit approval (Benevity-mediated). Every charity surfaced in the Cosmic 7 registry needs separate Apple-side approval. Timeline + process unclear.
- **B.G — Succession named candidates and protocol.** Article 5 §5.6 draft is a frame; Steward names specific successors and signs the cryptographic succession protocol before ratification.

### B.3 Open for later

- **B.1 — Stewardship succession.** Framed in §5.6 draft; see B.G above for operationalization.
- **B.2 — Opening cinematic creative brief.** Steward owns.
- **B.6 — Chess mode's AI opponent architecture.** Stage 4 spike.
- **B.7 — Save schema v1 → v2 migration path.** Trivial for v2 since no v1 users.
- **B.8 — Offgrid LAN transport protocol.** Partially addressed; WebRTC + mDNS confirmed.
- **B.9 — iOS 26+ on-device LLM.** Monitor Apple announcements.
- **B.10 — Chat moderation classifier choice.** Deferred — no minor chat at v2.
- **B.11 — User-authored mode discovery UX.** Post-v3.x.
- **B.12 — Kleos board public visibility.** **Removed** — no public kleos ranking (Article 13 §13.6).
- **B.13 — Charity registry curation UX.** Addressed partially in Article 5 §5.5.
- **B.14 — Apple submission timing.** No ship date; Apple submission timing is a function of readiness, not a schedule.

### B.4 Factual rechecks

- **Roblox DAU figure.** v0.1 cited 85M; reviewer flagged as stale. Use "100M+" as a conservative current number pending re-verification.
- **"Anthropic moderation endpoint."** No dedicated endpoint exists. Use "an Anthropic-quality moderation classifier (via Claude itself with a moderation system prompt), Perspective API, or custom."
- **Verify "Thebes (Marcus Fortini)"** as an interactive-fiction reference; strike if confabulated.

---

## Appendix C — Related Documents

- `MANIFESTO.md` — upstream of this constitution.
- `AGENT_BRIEF.md` (v1) — superseded in parts by this constitution.
- `ARCHITECTURE.md` (v1) — ADR-001 and ADR-003 survive; implementations throw.
- `whitepaper-omens-canon-engine.md` — canon-engine design; Article 11 incorporates by reference.
- `combat-system-spec.md` — ARPG-mode design doc.
- `FOUNDATION.md` + `FOUNDATION_DELTAS.md` — foundation spec; implemented incrementally against the mode frame.
- `SOURCE_TEXTS.md` — source-text rules; cited in Article 1 and Article 11.
- `THE_GUILD.md` — contributor tiers; cited in Article 5 and Article 13.
- `REVENUE_DELTAS.md` — Plutus patterns; cited in Article 12.
- `intro/STORYBOARD.md` — 23-page intro storyboard; first cutscene candidate (Article 10).
- `docs/adr/ADR-001-universal-repo.md` — universal repo design.
- `docs/adr/ADR-002-godot-as-launch-engine.md` — Godot engine choice.
- `docs/adr/ADR-003-content-as-data.md` — content-as-JSON decision.
- `docs/adr/ADR-004-license-decision.md` — AGPL commitment.
- `docs/adr/ADR-005-shell-scripting-language.md` (to be authored) — C# vs GDScript for the shell. **Blocks Stage 1.**
- `docs/studies/README.md` — Stage 0 R&D synthesis.

---

## Appendix D — Versioning and Change Log

| Version | Date | Author | Change |
|---|---|---|---|
| **0.2** | 2026-12-03 | Steward (@alchemisthomer) + Claude (alchemisthomer agent); external review by Claude web agent + Thoth persona | Response to external review. Preamble restructured (5 + 2 derived). Immutables rewritten: value-level not algorithm-level for the tithe; soften #7 and #16 for statutory rights; soften #5 for cross-pantheon equivalence; soften #15 for bounded upstream; add immutables for no-engagement-optimization, no-paid-randomization, root-key-rotation+succession. Article 2 adds §2.6 (OS framing is internal, not marketing) and §2.7 (Discovery is Library). Article 3 adds §3.2 (under-13 adult-account-with-child-profile architecture). Article 4 §4.3 rewritten (Virgil/Aeneid/Dante correction; Athena/Minerva equivalence). Article 5 §5.6 fleshed out (succession draft + root-key rotation). Article 7 §7.8 locks Path C as policy; Luau off roadmap. Article 9 §9.6 removes per-turn tithe framing. Article 11 §11.5 fixes Medusa origin (Perseus cycle); §11.6 fixes mentors-inside-books; §11.7 adds Crucible rename-pending note. Article 12 §12.2 rewritten to developer-pledge architecture; §12.5 caps Abyss; §12.7 receipt adds creator-pool line. Article 13 deletes public kleos ranking; §13.6 (no public ranking) new. Article 14 reconciles MP surfaces with under-13 restrictions. Article 15 §15.7 adds bounded upstream clause. Article 16 §16.5 adds root-key rotation. Article 17 expands under-13 architecture (§17.3), reconciles chat moderation (§17.6), fixes Asclepius self-harm routing (§17.5). Article 18 §18.6 fixes age-gate direction. Article 20 adds rules 18-21 (no forking Godot, build nothing ecosystem gives, no engagement-optimization in design, no paid randomization), retires rule 5. Article 21 §21.4 adds Luau + public kleos ranking to permanent-thrown list; §21.5 adds load-bearing lessons. Article 22 §22.1 corrects Mirror license to MIT. Article 23 §23.3 adds ratification gate: one mode in real hands. Appendix B updated with resolutions and new open questions (B.A–B.G). Appendix A updated.|
| **0.1** | 2026-12-03 | Claude (alchemisthomer agent) | Initial draft. Unratified. Open for review. |

Future amendments recorded here in reverse chronological order.

---

## Appendix E — What Omens Was (v1 state, frozen)

This appendix preserves the v1 state as of 2026-12-03, before the v2 nexus event. It is reference material.

### E.1 The v1 shape

Omens v1 (brain/1.7.x.x; last code commit 2026-10-23) was built as a Godot 4 .NET mobile iOS action-adventure game around a Library Hub with seven interactables and six playable scenes: Library Hub (book portal, Athena statuette, Atlas orb, Apollo solar disc, Chronos astrolabe, trophy wall, Hall of Mirrors archway); Beach awakening; Aeneid · Escape from Troy; Odyssey · Cyclops cave; Arthurian · Sword in the Stone; Areopagus; Hall of Mirrors.

### E.2 The v1 architecture

Godot 4.6.2 .NET; iOS launch platform. Content-as-JSON in `content/`; assets in `assets/`; integration in `integration/`; engines in `engines/`. Six singleton autoloads: AuthSession, SeedManager, GeneratorRegistry, Party, ReaderInventory, TrophyCase. Login via email magic link or Sign In with Apple. JWT auto-refresh via AuthSession. Cluster picker in login. Dynamic content contract. Combat chassis (10 verbs, HumanoidBase, CombatComponent, 3 AI behaviors, loot drops). Sovereign AI UI (provider chooser, BYOK envelope seal, Powered-by chip). Tithe math at `TitheMath.RatioPpm = 70_000` with banker's rounding and leftover accumulator. Cosmos-logos v2 sealed envelope primitives. Canon engine design (15 universes, 18 books, 346 chapters, 1,038 scenes) authored in content JSON; muse pipeline prototyped; Heracles canon-API backend designed, not built. Foundation v1 (EventBus / GameState / FSM / Log / DebugPanel / Telemetry / Wallet / StreamingLogSink) spec'd and partly implemented (PR #11, 156 tests).

### E.3 Launch state

- **Intended launch:** 2026-07-17.
- **Actual state at launch date:** incomplete. Pre-launch dependencies on `ApplicationProfile__c` refactor in olympus-grid blocked the revenue path.
- **Post-launch state:** silence. One commit after 2026-07-17. No users. No public release.

### E.4 Why v2 is a reset

The game lacked an existential hook. The architecture over-specialized on ARPG; Omens should host any kind of game. Integration over invention was the correct frame. The olympus-grid backend was in flux under the 2.7 refactor. No users and no public release; the reset cost was zero.

### E.5 Why v1 is preserved

The v1 content authoring (15 universes, 18 books, canon JSONs), the source-text work (approved translations + MANIFEST), the intro storyboard (23 Greek pages), the character assets, the TitheMath, the cosmos-logos protocol knowledge, the Plutus contract knowledge — all of it is reusable. The reset is of the shell and the scene implementations, not of the content and the knowledge.

### E.6 What survives from v1 into v2

See Article 21 §21.1.

### E.7 What does not survive

See Article 21 §21.3 and §21.4.

### E.8 Historical significance

Omens v1 was the author's first attempt at operationalizing the manifesto. Its lessons are the reason v2 exists. The decision to reset is the acknowledgement that the manifesto deserved an architecture it did not yet have.

---

**End of Omens Constitution v0.2.**

*Λόγος ↻ Λόγος*

`Γένοιτο.`
