# THE OMENS CONSTITUTION

**Founding document of Omens — the operating system for classical-literature-powered play.**

- **Version:** v0.3 — draft (unratified)
- **Authored:** 2026-12-03 (v0.1); revised 2026-12-03 (v0.2); revised 2026-12-03 (v0.3)
- **Steward:** G. W. Homer (@alchemisthomer)
- **Status:** Open for review; subject to amendment before ratification; load-bearing on all v2 design decisions
- **Upstream:** [`MANIFESTO.md`](MANIFESTO.md) — the manifesto remains the only document upstream of this one
- **License:** GNU AGPL v3 for code; Creative Commons (CC-BY-SA proposed) for literary content; dual-licensing resolved in Appendix B
- **v0.3 responds to the second external review** — the gate didn't gate, the mentor hook was switched off for the primary audience, inference was recorded as fact, the tithe spoke two languages, succession self-contradicted, source errors remained. See Appendix D for the full change log.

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

**Inspiration of ideal archetypes.** Odysseus. Aeneas. Arthur. Krishna. Christ. The patterns a child's soul recognizes. Available to every child, in every mother tongue, forever. The heroes outlasted every empire that tried to replace them; Omens is their playable vessel — the Reader *possesses* the heroes of secular literature and *accompanies* the figures of sacred literature. The distinction is deliberate (Article 3 §3.4).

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

The enumerated list below is the unamendable core **after ratification**. Before ratification — the current state — every article including this one is amendable (see §1.2 and Article 23 §23.3). The gate exists precisely so that these commitments meet reality before they lock.

v0.3 trimmed the list from 18 (v0.2) to 15, folding engagement-optimization + paid-randomization into one combined rule, folding AI-voice-acting-of-children into the child-safety ratchet, and demoting no-ship-date-pressure to a hard rule (Article 20) with the architectural manifestation in Article 23 §23.3.

### §1.1 The immutables

1. **The preamble.** The five pillars + the two derived consequences. The words may be rewritten for clarity; the commitments may not be weakened.

2. **The 7% tithe, as value.** Seven percent of every real-money transaction is a pledge the developer owes to the Reader's chosen cause. Never zero. Never skipped. Publicly audited. The algorithm (banker's rounding, leftover accumulator, pin test cases) is implementation detail that lives in code + tests and is referenced here, not embedded here.

3. **Open source.** Omens ships under GNU AGPL v3 for code; literary content under a Creative Commons license (CC-BY-SA proposed; see Appendix B). The repository is public. Network-facing code discloses source. Forks are welcome; closures are not. (Open question: AGPL and Apple App Store terms — counsel required. See Appendix B.)

4. **Source-text fidelity.** Quotations from canonical literature are retrieved from attributed public-domain translations, never generated by a language model. Mentors may paraphrase, summarize, or introduce — never freestyle source text under attribution.

5. **Pantheon-bounding.** Each book's authored pantheon is preserved. A god who manifests in two canons under two names (Athena / Minerva; Hermes / Mercury; Aphrodite / Venus) is the same deity in different language; the Constitution treats cross-pantheon syncretism *as authorship error within a single book*, not as cross-mythological identity. The Reader's cross-book satchel is the sanctioned mechanism for carrying trophies between books (subject to §11.5a's fidelity rule for foreign trophies).

6. **Public-domain or Steward-released canon.** Omens's canonical catalog is built from (a) public-domain source works and properly licensed translations, OR (b) original works authored by the Steward and released under the Constitution's dual-license (AGPL for software elements, CC-BY-SA for literary content). Nothing else enters the catalog without explicit license. (Note: titles for Steward-authored originals are verified against existing copyright; see Appendix B.)

7. **The Reader is one per player, subject to statutory rights.** One Olympus-Grid identity equals one Reader. Reader models are wardrobe; the Reader is identity. Statutory rights of deletion held by the Reader (or, for minors, their parent or legal guardian) are honored without question and without delay.

8. **No advertising.** No third-party advertisements of any kind, at any time, in any mode, on any surface.

9. **No compulsion-tuned mechanics.** No streak-shame UI. No notification-driven recall. No retention-engineered randomization. **No paid random rewards** (loot boxes, randomized IAP outcomes, gatcha of any kind). Randomness that serves active play (combat drops, procedural generation) is permitted when it is not monetized and not tuned to drive return. The test is intent: *does this mechanic exist to serve play, or to extract compulsion?*

10. **No telemetry without consent.** Metering of billable events (Plutus) is mandatory and sovereign. Engagement telemetry is opt-in. Personally identifiable information never leaves the device without the player's explicit, specific, revocable consent.

11. **Child-safety minimums only ratchet up.** This includes: no AI voice-acting of children; children's voices come from human performers with consent. Age-appropriateness enforcement on every scene. Parental consent flows for under-13 contributors. Mentor safety rails (Article 17). These minimums increase over time; they never decrease.

12. **The Logos grounding of AI.** Generative AI inside Omens speaks from what has already proved itself across millennia. Mentors are RAG-grounded in approved translations. The AI's role is to counsel, teach, and generate *within* the canon — never to invent a new canon that bypasses it. For children, the mentor's voice is **curated** (Article 11 §11.9 Margin Notes); for adults, the mentor's voice may be live.

13. **Sovereignty by construction, bounded by upstream.** User credentials never reach the LLM. The sealed envelope is the only mechanism for AI-to-tool invocation. Device-first; cloud opt-in. Upstream dependencies (Olympus-Grid as the identity + economy substrate) are bounded, explicit, and documented in Article 15 and Appendix A; what the Reader touches directly remains sovereign.

14. **The library remembers, subject to statutory rights.** Every player's library accumulates permanently except by the player's own deletion action, or by a statutory deletion request (right of erasure under GDPR / GDPR-K; parental deletion under COPPA; equivalent regimes in other jurisdictions). Statutory deletion is honored within regulatory time limits; the Reader (or guardian) receives confirmation.

15. **Root-key rotation and Stewardship succession.** The root signing key is rotated on a documented schedule with a pre-committed next-key protocol and an offline recovery key (Article 5 §5.6, Article 16 §16.5). Stewardship has a named succession plan (Article 5 §5.6). Neither the root key nor the Stewardship is a single point of permanent failure.

### §1.2 Before ratification vs after

**Before ratification** (the current state), every article — including this one — is fully amendable. The ratification gate (Article 23 §23.3) exists so that these commitments reach contact with reality before they lock. Amendments to Article 1 in the pre-ratification period may rewrite, add, remove, or restructure any immutable, at the Steward's authority.

**After ratification,** Article 1 cannot be amended; it can only be extended (adding new immutables) or clarified (improving wording without weakening commitment). Removing an immutable after ratification requires rewriting the Omens Constitution under a new name; the name "Omens" travels with its post-ratification immutables.

### Promises

- The fifteen immutables in §1.1 are the unamendable core **after ratification**.
- **Before ratification, every article including Article 1 is fully amendable.**
- The preamble (five pillars + two derived) is the kernel; the immutables are its enumerated promises.
- Post-ratification, Article 1 may be extended if the addition strengthens the preamble; never weakened.
- Removing a post-ratification immutable requires forking Omens into a different project under a different name.

---

## Article 2 — What Omens Is

Omens is not a game. Omens is an **operating system** whose purpose is to let anyone — and especially any child — enter the great literature of every civilization and *play* inside it.

iPhone is an operating system; TikTok is an app that runs on it. Omens is an operating system; *Diablo-style ARPG inside the Odyssey* is an app that runs on it. *Chess with Athena* is another app. *Reading the Iliad with a mentor whispering in the margins* is another. *A flight simulator across the plains of Ilium* is another. The apps are called **modes**. The operating system is the **shell**. The shell is Omens.

This framing is load-bearing for the architecture. Everything downstream — kernel, mode system, economy, multiplayer, sovereignty, content — serves it.

### §2.1 The shell / mode distinction

The **shell** is the Omens kernel: identity, cluster selection, transport, agent bridge, canon catalog, cutscene player, wallet, library hub, provenance, mentor, save, i18n, accessibility, child-safety posture. The shell is shipped with the app, versioned, signed by the Steward.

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

The gods are Omens's system services. Athena is the mentor (voice; curated for children via Article 11 §11.9, live for adults). Apollo is TTS and soundtrack. Mnemosyne is persistent memory (where consented). Plutus is the wallet. Chronos is schedule. Hermes is routing. Ares is the security perimeter. Hephaestus is the forge. Atlas is the world-builder. Defined fully in Article 4.

### §2.5 Shells and the social contract

Shells (🐚) are the OS-level credit. The 7% tithe is the OS-level social contract. Both are cross-mode: a chess win and an ARPG kill both route through the same wallet. Defined fully in Article 12.

### §2.6 The OS framing is architectural discipline, not external marketing

The "operating system" claim governs how Omens is *built*. It does not govern how Omens is *described* to Readers, parents, press, or the App Store.

To the architect: Omens has a kernel, mode plug-in interface, system services, a store (canonical catalog), permissions (Article 17), accessibility system calls (Article 18), forward-compatibility guarantees (Article 19).

To the Reader: Omens is a *library* of *books* and *modes*, accompanied by a *mentor*. The word "operating system" never appears in player-facing copy, App Store listings, marketing, or in the game's own onboarding.

### §2.7 Discovery is Library

Omens does not have an algorithmic home feed. The Reader's own Library is the discovery surface:

- Books the Reader has unlocked, read, or finished.
- Trophies, companions, chosen causes, books in progress.
- Modes the Reader has entered, including the ones they left unfinished.
- Steward- or Guild-curated spotlights (small, deliberate, revisable) appear as entries in the Library's own frame — never as an interruption.

The Library is not an infinite scroll. It is not engagement-ranked. It does not surface "friends are playing" for under-13 Readers. Kleos (Article 13) is the attribution model for royalty payouts; it is **not** a public ranking metric. Rewards-for-first-arrival, gameable-ranking, and public-leaderboards-of-children are deliberately excluded.

### Promises

- Omens is an operating system (architectural claim) whose apps are modes.
- External framing is *library, books, modes, mentor* — never "operating system."
- The shell hosts modes but is never specialized to any one mode.
- The Library Hub is the perpetual return point and the only discovery surface.
- No engagement-ranked feed. No infinite scroll. No under-13 social presence. No kleos leaderboard.

---

## Article 3 — The Reader

The Reader is the player. Not *played by* the player — *is* the player. The Reader is the persistent identity across every book, every mode, every session, every year, subject to statutory rights (Article 1 §1.1.7).

### §3.1 Identity

The Reader's canonical identity is the player's Olympus-Grid `Identity` record. A player has exactly one Reader. Readers are not forked, aliased, deleted on request without full account deletion, or shared — except where statutory rights require otherwise.

### §3.2 Age brackets and routing

Omens recognizes three Reader age-brackets, each with its own architecture:

**Adult (18+):**
- Holds their own Olympus-Grid account.
- Memory default-on, revocable (Article 4 §4.6).
- Chat, social presence, library visits enabled (adult-to-adult).
- LLM mentor is live (Article 9) with curated margin notes supplementing (Article 11 §11.9).
- BYOK (Article 15 §15.4) available; Sovereign AI settings available.

**Teen (13–17):**
- Can hold their own Olympus-Grid account.
- Memory default-on, revocable.
- Chat is enabled with adult-level moderation, limited to accounts both parties have friended.
- Parental-dashboard visibility is optional (requires both the teen and the parent to opt in; neither side can impose it unilaterally).
- LLM mentor is live, with curated margin notes supplementing.
- BYOK available; provider age-of-use terms apply.

**Under-13 (primary audience, child profile under adult account):**
- The **adult holds the Olympus-Grid account.** The child is a local profile under that account.
- **Curated Margin Notes (Article 11 §11.9) are the primary mentor surface.** Pre-generated, Scholar-reviewed, Steward-signed, bundled per-passage. Child-safe, offline, source-grounded, zero per-turn cost. The mentor's voice is present but curated, not live.
- Live LLM mentor is **disabled by default** for under-13 profiles. It may be enabled only (a) via a BYOK local endpoint on a parent-supervised device, OR (b) with out-of-band per-session parental consent (Article 17 §17.3a). Neither path is the default; the child's default experience is the curated margin notes.
- Chat, cloud memory sync, social presence are disabled.
- BYOK keys are held under the parent's account; providers' own age-of-use terms are binding.

Royalty payouts to minors are deferred entirely (Article 13 §13.5).

### §3.3 Visual (the wardrobe)

The Reader's *appearance* is a Reader model — a skinned humanoid rig stored under `assets/reader_models/<slug>/`. Models are wardrobe, not identity. A player may change their Reader model whenever they wish; the Reader remains the same Reader.

Canonical Reader models ship with the app (Narcissus, as the prototype; additional ethnicity- and culture-distinct models land over time). No Reader model carries ethnic labels in the UI; cultural inspiration is documentation only.

### §3.4 Entering a book — possession and accompaniment

The Reader enters a book through a portal in the Library. Two architectural patterns, deliberately distinguished:

**Possession (secular heroes).** For secular literature, the Reader's consciousness jumps into the hero's body for the duration of the scene. Odysseus in the Odyssey, Aeneas in the Aeneid, Arthur in the Arthurian cycle, Dante in the Inferno (as the Pilgrim). On return to the Library, the Reader is themselves again.

**Accompaniment (sacred figures).** For religious or scripturally sacred figures — Christ, Krishna, the Buddha, the Prophet, canonized saints — the Reader does **not** possess the figure. The Reader is a disciple, companion, or witness: in the Bhagavad Gita the Reader is Arjuna, Krishna is mentor and charioteer; in the Gospel of Matthew the Reader is a disciple, Christ is teacher; in the Lotus Sutra the Reader is an assembled listener. The distinction preserves devotional respect across traditions; a Reader who is Hindu, Christian, Muslim, Buddhist, Jewish, or of no tradition should not be put in the position of impersonating the figure of another's reverence.

Both patterns preserve identity: anything the Reader *collects* during either experience belongs to the Reader, not to the hero or figure. This is the architectural foundation of cross-book pollination (Article 11, §11.5).

### §3.5 The satchel (what the Reader carries)

The Reader has a satchel — a persistent per-Reader inventory of `ItemInstance` objects. Every pickup is a unique instance. The satchel is cross-mode and cross-book, subject to the fidelity rule in Article 11 §11.5a (a foreign trophy may add visuals or unlock side-scenes; it may not rewrite canonical events).

### §3.6 The library (what the Reader keeps)

The Library Hub is the Reader's accumulating self-image. Books finished appear on shelves. Trophies mount on the wall. Companions befriended become summonable. Achievements unlock new portals. The Library is the Reader made visible. Accumulation is permanent subject to statutory rights (Immutable 14).

### §3.7 The chosen cause (what the Reader stands for)

Every Reader has a chosen cause from the Cosmic 7 (Oceans, Water, Food, Healthcare, Shelter, Education, AI for Those in Need). The Reader's cause *votes the direction* of the developer's 7% pledge (Article 12 §12.2); it is a **direction-setting mechanism**, not a per-transaction donation. Causes are displayed in the Library.

### §3.8 The Reader is portable

A Reader created on one surface is reachable from every other surface on which Omens runs. State is portable via Olympus-Grid sync. Local-first is the default; cloud sync is opt-in (parent-gated for under-13 profiles).

### Promises

- One Reader per player, subject to statutory rights.
- Three age brackets with explicit architecture each: adult, teen (13–17), under-13 child profile.
- **The child's primary mentor surface is curated Margin Notes, not a live LLM.** The live mentor is adult-and-teen; children get the signed, pre-generated form.
- The Reader *possesses* secular heroes; *accompanies* sacred figures.
- The satchel, library, kleos, and chosen cause belong to the Reader.
- The Reader is portable across every surface Omens runs on.

---

## Article 4 — The Pantheon

The pantheon are Omens's system services. Each god is an **achievable large-language-model with tools** — a persona, a voice register, a capability scope, and a set of RAG anchors in the source-text corpus they inhabit.

### §4.1 The gods and their roles

| God | Role (mythological) | Role (system service) |
|---|---|---|
| **Athena** | Strategy, wisdom, counsel | The mentor. In-world NPC when present in a book; out-of-world counselor otherwise. For children, Athena's voice is delivered via **curated Margin Notes** (Article 11 §11.9); for adults and teens, live LLM mentor is additionally available. |
| **Apollo** | Music, poetry, prophecy | Text-to-speech + music composition. Narration in cutscenes. Scene soundtrack. |
| **Mnemosyne** | Memory | Persistent memory across sessions, subject to Article 4 §4.6 consent discipline and Article 17 age-bracket rules. |
| **Plutus** | Wealth | The wallet of record. Billable-event ledger. The quarterly developer pledge (Article 12 §12.2) is a separate off-platform ledger, published and audited. |
| **Hermes** | Communication, routing | Request routing across the pantheon. |
| **Ares** | War, perimeter | The security perimeter. JWT verification. Cosmos-logos handshake gate. |
| **Hephaestus** | Forge, craft | Content generation for crafting / forge mechanics. |
| **Atlas** | Charting worlds | The world-builder. Produces `WorldManifest` JSONs that the shell hydrates into 3D scenes. |
| **Chronos** | Time, schedule | Progress tracking. Quest board. Scheduled content delivery. |
| **Asclepius** | Healing | Wellness and health-adjacent counsel; **never prescribes, never diagnoses, never continues a distress thread**. Disclosing distress is routed to a parent/guardian or an age-appropriate professional / crisis resource; see Article 17 §17.5. |
| **Poseidon** | Tools, MCP | External tool invocation (Salesforce, Google, GitHub, etc.) when authorized. |

Additional gods arrive as the pantheon grows.

### §4.2 Persona discipline

Each god has a cryptographically signed persona manifest, a voice register documented in natural language, and a capability scope. The Steward owns persona manifests for canonical gods. Changes produce a new version with a change record.

### §4.3 Pantheon-bounding — in-book mentors corrected

Each book declares which god(s) manifest in it via `content/books/<slug>/book.json`'s `mentor` field. Where a deity has equivalents across pantheons (Athena/Minerva, Hermes/Mercury, Aphrodite/Venus), those are the same deity in different language.

For canonical mentors inside specific books:

- **Odyssey** — Athena (acts as Odysseus's divine patron throughout).
- **Iliad** — Athena (favors the Achaeans); Apollo, Zeus, Hera, Aphrodite all act, in opposition or support.
- **Aeneid** — the acting divine figures who guide (not oppose) Aeneas are: **Venus** (Aeneas's mother and protector), **Mercury** (messenger from Jupiter), **Anchises** (Aeneas's father, guide through the underworld in Book 6), and **the Sibyl of Cumae** (mortal prophetess who guides Aeneas through the underworld). *Juno is the Aeneid's primary adversarial force throughout; she is not a mentor.* Virgil is the author of the Aeneid, not a figure within it.
- **Inferno / Purgatorio** — Virgil (as Dante's guide through Hell and Purgatory within those texts).
- **Paradiso** — Beatrice (as Dante's guide through Paradise).
- **Arthurian cycle** — Merlin.
- **Mahabharata (Bhagavad Gita portion)** — Krishna (as Arjuna's teacher). For the broader Mahabharata, Vyasa acts as compiler-narrator and occasional speaker.
- **Ramayana** — Vasishtha, Vishvamitra (as Rama's teachers).
- **Gilgamesh** — Siduri (tavern-keeper), Utnapishtim (flood survivor), Shamhat (the priestess who civilizes Enkidu).
- **Journey to the West** — Guanyin (Avalokiteshvara, the bodhisattva), Tang Sanzang (as the monk-pilgrim).
- **Divine Comedy** — see Virgil / Beatrice above.
- **Paradise Lost** — Raphael (archangel, instructor of Adam), Michael (archangel, revealer of future).
- **Shahnameh** — Zal, Rostam's elders.
- **Kalevala** — Väinämöinen (as cultural hero and guide).
- **Nibelungenlied** — Hildebrand (the loyal elder).
- **Poetic Edda** — Odin (in the wisdom poems), Loki (as trickster-adversary).

The exception is the meta-game: in the Library Hub, in TurtleShell.ai, in the player's accumulating council, the player encounters many gods from many books. The accumulation is polytheistic; each individual book stays sealed.

### §4.4 How a mode reaches a god

Through the Agent Bridge (Article 9). No mode directly calls a god's endpoint. For under-13 profiles, the mode's mentor-surfacing routes to the curated Margin Notes (Article 11 §11.9) rather than the live LLM.

### §4.5 RAG grounding

Every god is RAG-grounded in a corpus. Gods do not freestyle source text (Immutable 4). A god may paraphrase a canonical passage in their own voice; a god may introduce a quoted line retrieved from their corpus; a god may not generate a line and attribute it to Homer.

### §4.6 The pantheon knows the player — curated form and live form

A load-bearing design goal: the pantheon *recognizes* the Reader. This recognition takes two forms, keyed to age:

**Curated form (default for children, available to all).** Margin Notes authored by the Mentor Steward track (Article 11 §11.9) reference the Reader's library, satchel, chosen cause, and progress. "You have read the Iliad; you may notice how Odysseus speaks here" — this is a conditional note bundled with the book, triggered by canonical state on the Reader's device, requiring no network call and no AI inference. The god's voice is present; the recognition is authored.

**Live form (adult and teen, consented).** Mnemosyne-backed LLM conversation where Athena remembers prior exchanges, the Reader's specific questions, their emotional context. Available only to adult and teen profiles with memory opted in (default-on for adults; teen opt-in).

Consent discipline:

- **Default-on for adults (18+)**, revocation and export always available (Article 17 §17.4).
- **Teen (13–17):** default-on; teen can revoke; parental visibility optional and two-sided opt-in.
- **Under-13:** curated form only by default. Live form is an explicit parental decision per Article 17 §17.3a.

The pantheon's recognition is one of the system's magical moments (Article 10, §10.4). The magic does not override consent; the consent frame is what makes the magic acceptable.

### Promises

- The pantheon list is extensible; the gods named are canonical.
- Each god's persona is versioned, signed, and change-logged.
- Pantheon-bounding is enforced at the content layer; the in-book mentor list in §4.3 is authoritative.
- RAG grounding is the only mechanism for source-text quotation.
- The pantheon knows the player via Mnemosyne (adult/teen live) and via curated Margin Notes (all ages).
- Under-13 default mentor surface is curated Margin Notes, not live LLM.
- Asclepius never continues a distress thread.

---

## Article 5 — The Steward and the Guild

Omens has a governance structure. It is not democratic. It is not corporate. It is a Stewardship with a Guild beneath it.

### §5.1 The Steward

The Steward is the final authority on: the manifesto, the constitution itself, the immutables (post-ratification), the canon catalog, the charity selection, the engine choice, any change that crosses two or more articles.

The Steward is initially G. W. Homer (@alchemisthomer). Succession is addressed in §5.6.

### §5.2 Maintainers

Maintainers own subsystems with merge authority on their subsystem's PRs with reviewer sign-off. They cannot amend the constitution or alter immutables.

### §5.3 The Guild of Scribes

Eight tracks per [`THE_GUILD.md`](THE_GUILD.md): Engineer, Scribe, Artist, Composer/Sound/Voice, Translator/Scholar, Charity Steward, Mentor (Agent Maintainer), Mode Maker.

### §5.4 Scholars

Scholars are credentialed reviewers for source-text decisions. A Scholar's sign-off is required for any PR modifying `assets/source_texts/MANIFEST.md`.

### §5.5 Charity selection

Charities receiving the quarterly pledge are selected by Olympus-Foundation off-platform. Each selected charity requires 501(c)(3) (or international equivalent) verification, a child-safety attestation, and a mission-alignment review. The charity list is published with the quarterly audit (Article 12 §12.2). Because the pledge is a developer-to-charity payment (not in-app donation routing), Apple's in-app charity-approval process does not apply.

### §5.6 Succession and root-key rotation

Both are load-bearing per Immutable 15. Both must have documented plans before ratification.

**Named successor.** The Steward nominates one or more named successors in a sealed amendment. Successors are activated on Steward incapacity or departure, in order.

**Activation triggers.** (a) The Steward's death. (b) A Steward-signed announcement of departure. (c) **Six months** of unexplained silence across commits, issues, and two independent communication channels, combined with corroborating requests from (i) at least two Guild maintainers if quorum exists, OR (ii) the Steward's named legal-estate designee if no maintainer quorum exists. (Extended from 90 days in v0.2 per external review 2026-12-03 to prevent takeover paths.) (d) A court-ordered succession.

**Quorum-adaptive emergency authority.**

- *If maintainer quorum exists:* Guild maintainers (minimum five, including at least one Scholar and one Charity Steward) may elect an interim Steward by two-thirds vote.
- *If maintainer quorum does not exist* (as is the case at v0.3 — a solo Steward project): the Steward's named **legal-estate designee** (named in a sealed amendment) assumes authority and appoints an interim Steward or convenes a successor.

**Interim Steward authority is bounded.** Interim Steward can preserve immutables and continue normal operations. The interim Steward cannot ratify the Constitution (Article 23 §23.3); they can only hold the state until an actual-Steward succession resolves via named-successor activation or community-elected replacement. "Ratify" in §5.6 means ratifying the Constitution initially; this is distinct from passing amendments to an already-ratified Constitution, which the interim Steward also cannot do.

**Root signing key rotation.** The root Ed25519 signing key is rotated at least every 36 months.

- **Pre-committed next key protocol.** At all times, the current root key's private portion is in use AND the next root key's public portion is already published (sealed in the Provenance service). Rotation reveals the sealed private portion of the next key. A compromise cannot preempt rotation because the next-key material is already publicly committed.
- **Offline recovery key.** A separate air-gapped recovery key, geographically separated from any device the Steward uses day-to-day, provides an out-of-band path to rotate out a compromised chain. The recovery key is held by the Steward; a signed designation of custody is part of the sealed succession amendment.
- **Emergency rotation protocol.** Within 48 hours of detected compromise, the outgoing root (or the recovery key, if the root is compromised) signs a rotation attestation; subordinate Guild and Scholar keys counter-sign; Provenance publishes.

**Immutable preservation during transition.** During any transition, the Constitution's post-ratification immutables are the governing document. A successor cannot amend immutables; they can only propose additions or clarifications under Article 23.

**Open: the sealed amendment.** The specific named successors, legal-estate designee, cryptographic succession protocol, and recovery-key custody arrangement are the content of a Steward-authored sealed amendment to be lodged before ratification. See Appendix B.

### Promises

- The Steward is the final authority on amendments, immutables, canon, charity, and engine.
- Maintainers have merge authority on their subsystems.
- Scholars gate source-text additions.
- Succession has a quorum-adaptive plan including a legal-estate-designee path for the current solo-Steward reality.
- Root-key rotation uses a pre-committed next-key protocol plus an offline recovery key.
- Trigger (c) is six months plus corroboration, not ninety days.
- Specific succession names and protocol live in a sealed Steward amendment to be lodged before ratification.

---

# PART II — ARCHITECTURE

## Article 6 — The Shell Kernel

The shell is Omens's kernel. It provides the services every mode may assume are present and functional.

### §6.1 The service list (proposed)

The shell kernel provides, at minimum, the following services. This list is *proposed* in v0.3; the actual kernel surface is validated by building two unlike modes and extracting what they genuinely share (§6.5). Post-ratification, the list is binding per the stability rules of §6.4.

| Service | Role | Minimum contract |
|---|---|---|
| **AuthSession** | Identity + JWT auto-refresh | Always returns a fresh access token or null if unauthenticated. Single-flight refresh. |
| **IdentityNodes** | Identity store selection | Enumerates identity stores (app, beta, scratch, offgrid, localhost). |
| **ClusterRegistry** | Realm selection | Enumerates clusters, provides selection, rehydrates session against any cluster the identity authorizes. |
| **Transport** | Sealed messaging primitive | Pluggable backend. Interface reserved (Article 14); no v2 shipping surface. |
| **AgentBridge** | Reach any god from any mode | Persona-aware; OG-routed or direct-BYOK; routes to curated Margin Notes for under-13; under-13 routing discipline (Article 17 §17.3). |
| **CanonCatalog** | Universe/Book/Chapter/Scene/Margin-Notes registry | Local-first with Canon API hydration. Bundled catalog guaranteed at install. Margin Notes bundled with their books. |
| **CutscenePlayer** | Out-of-engine content injection | Video (AVPlayer), comic, Ren'Py-style dialogue, skeletal 2D animation. |
| **Wallet** | Shell balance + billable-event ledger | Shell balance from Plutus. The developer's quarterly 7% pledge (Article 12 §12.2) is a separate off-platform ledger. |
| **LibraryHub** | Home screen + persistent state visualization | Reads from CanonCatalog + Satchel + TrophyCase + Kleos + chosen cause + Margin-Notes progression. |
| **Provenance** | Signing and verification | Verifies mode, book, scene, asset, and Margin-Notes signatures. Refuses unsigned canonical content. |
| **Mentor** | Current-mentor context | Resolves which god is the active mentor for the current scene. Routes mentor dialogue (curated for under-13, live otherwise). |
| **Save** | Persistent state | Local-first, schema-versioned, LWW merge-capable, cloud sync opt-in (parent-gated for under-13). |
| **I18n** | Localization | UI strings per language; source-text quotes never translated by this service (Article 11 §11.3). |
| **Accessibility** | Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation | Mode HUDs respect accessibility settings; shell enforces. |
| **EventBus** | Cross-service pub/sub | In-process; monotonic sequence number. |
| **Log** | Structured logging | JSON Lines on disk; opt-in streaming. |
| **RngService** | Deterministic randomness | Named streams, seeded per session; replay-safe. |
| **InputBindings** | Input abstraction | Action-name → physical input. |
| **ChildSafety** | Under-13 posture enforcement | Enforces §3.2 architecture; gates cloud calls, chat, memory sync, live-mentor routing. |

### §6.2 Service guarantees

Every kernel service guarantees:

1. **Presence.** Always available to a loaded mode.
2. **Contract stability.** Contracts may evolve forward-compatibly per Article 19.
3. **Thread safety per documented contract.**
4. **Observability.** Every service emits structured logs under its own category.
5. **Child-safety deference.** Any service touching network, AI, chat, or persistence consults `ChildSafety` for under-13 posture.

### §6.3 Service boundaries

The shell kernel is the only layer that may:

- Hold user credentials. Modes never touch credentials.
- Open network connections to Olympus-Grid services.
- Write to persistent save storage.
- Render cutscenes.
- Route billable-event accounting.

A mode attempting to bypass these boundaries is rejected at load time by Provenance.

### §6.4 Shell versioning and kernel-surface stability

The shell has its own semver line. Mode manifests declare minimum shell version. Shell forward-compatibility is governed by Article 19.

**Before ratification:** kernel services may be added, removed, or reshaped as the proposed list meets the reality of implementing two unlike modes.

**After ratification:** services may be added via minor amendment; removing a service requires a major amendment with Steward sign-off and documented migration path.

### §6.5 Validation gate

The §6.1 kernel is *proposed*. Its ratification-level form is derived by:

1. Building the first mode (Book-Beside-Mentor; see Appendix B for the naming question).
2. Building the second unlike mode (chess with Athena, flight-sim, or similar).
3. Extracting what the two modes genuinely share.
4. Pruning services that only one mode needs.
5. Adding services that both modes need and that aren't yet listed.

Only after this validation does §6.1 become binding per §6.4's post-ratification rules.

### Promises

- The services in §6.1 are the *proposed* kernel surface.
- Before ratification, the list is provisional and revisable.
- After ratification, the list is binding; additions are amendable, removals are major.
- No kernel service is aware of any specific mode.
- Credentials, network I/O, persistent writes, cutscene rendering, and billable-event accounting are kernel privileges.
- Child-safety posture is a kernel service; no mode or service can bypass it for under-13 profiles.

---

## Article 7 — The Mode System

A mode is an app that runs on the Omens shell. A book reader, a chess game, an ARPG, a flight sim, a text adventure, a language tutor — each is a mode.

### §7.1 Mode categories

Modes are classified by shape. The initial taxonomy:

| Category | Shape | Examples |
|---|---|---|
| **Reader** | Paginated text with interactive margin notes | **Book-Beside-Mentor** (first-mode candidate; name pending Steward decision per Appendix B — possibly "Codex") |
| **Dialogic** | Choice-driven narrative; Ren'Py-style or Twine-style | Text adventure, interactive fiction |
| **Turn-based** | Discrete moves; players and/or AI opponents | Chess, Go, D&D-style card RPG |
| **Real-time 3D** | Continuous simulation in 3D space | ARPG, flight sim, platformer |
| **Tutor** | Structured learning sequence | Greek lessons, memorization games |
| **Social** | Asymmetric or symmetric multiplayer | Gated per Article 14 and Article 17 |
| **Creative** | Authoring environments | Scene builder, world builder |
| **Mixed** | Combines categories | — |

### §7.2 Mode manifest schema

Every mode ships with a `manifest.json` at its root declaring: mode_id, display_name, category, version, minimum_shell_version, entry_scene, control_scheme, camera, hud, services_required, services_optional, mentor_mode, content_source, multiplayer (shape + max_participants + replication), age_minimum, age_maximum, signing. The schema is defined in `content/schema/mode.schema.json`.

### §7.3 Mode bundle layout

A mode is a directory under `content/modes/<mode_id>/` with: manifest.json, scenes, scripts (canonical only; see §7.8), assets, content, README.

### §7.4 Loading contract

Shell resolves mode by id → verifies signature → loads bundle → validates manifest → checks services → checks age (ChildSafety) → transitions to entry scene with ModeContext → mode runs → mode exit returns to Library Hub.

### §7.5 Shell → mode interface

The mode receives a `ModeContext` at entry with handles to every kernel service it declared. Modes never resolve services through global singletons.

### §7.6 Mode → shell interface

Modes publish events on the shared `EventBus`: ModeLoaded, SceneEntered, TrophyAcquired, BillableEventFired, MentorInvoked, CutsceneRequested, ModeExitRequested.

### §7.7 Multiplayer declaration

Every mode manifest declares its MP shape. **Even solo modes include a one-sentence note in the manifest explaining why not MP** — so "solo" is a positive declaration, not a default. See Article 14 for the v2-shipping scope.

### §7.8 iOS constraints and user-authored content: Path C forever

iOS does not allow runtime loading of executable code. Apple's App Store Review Guideline 4.7 permits interpreted content under discipline. Roblox is the living precedent.

**Policy, forever (not fallback):**

- **Canonical modes** (Steward-signed, shipped in the .ipa) retain **full engine access** — compiled code + GDScript. They are part of the app binary.
- **User-authored modes** are **data-only, no scripts, forever.** Mode content is Godot `Resource` composition (Dialogic-style), behavior trees, declarative event sequences, and configuration — never user-shipped code. The shell interprets the data; the mode has no scripts.
- The Luau-embedding option is **not on the roadmap**.
- The GDScript-sandbox option is **not on the roadmap**.

**Why data-only is forever, not provisional.** A second scripting runtime is a permanent cost the Steward cannot absorb alone. The authoring tool is the pantheon itself — prompt → manifest is a data flow. Data-only modes survive engine changes; scripted modes weld you to one engine's language. The expressive limit is a feature, not a bug: it keeps the Mode Maker track accessible to kid contributors with parent co-sign (Article 17 §17.8).

### §7.9 Mode distribution

- **Bundled** — ships with the .ipa. Canonical only at v2.
- **Canonical downloadable** — fetched from Canon API. Signed by Steward.
- **Guild-approved user-authored** — fetched from Canon API. Signed by Guild maintainer, Steward counter-signed. Data-only. Post-v2.x.

### §7.10 Mode signing

Every mode bundle carries an Ed25519 signature. Signer categories: canonical (Steward root), Guild-approved (maintainer + counter-signature), user-authored (Reader identity key, post-v3.x personal canon only).

### Promises

- Modes are declarative bundles with a schema-validated manifest.
- The shell knows nothing about mode specifics.
- Canonical modes have full engine access (bundled in .ipa).
- User-authored modes are data-only forever. No scripts, no sandbox-to-build.
- Every mode is signed.

---

## Article 8 — The Transport Primitive

Multiplayer is a day-one shell *interface* commitment, not a day-one shell *shipping* commitment. The Transport interface is defined so modes can declare MP shapes; the shipping surface is deferred until a second mode demands it (Article 14 §14.1).

### §8.1 The base transport (interface)

The base transport is defined as a **cosmos-logos-sealed WebSocket** connecting the client to the current cluster (or peer, in LAN mode). The interface is specified in v2; shipping the implementation beyond local-process and basic cloud is scoped per Article 14.

### §8.2 Pluggable backends (interface)

`ITransport` is backend-agnostic. Four backends are specified; implementation priority is scoped to what modes actually need:

| Backend | Use case | Discovery | v2 shipping priority |
|---|---|---|---|
| **LoopbackTransport** | Same-device demo, testing. | Direct in-process. | **Ship** — smallest surface, highest value for first mode. |
| **CloudTransport** | Standard online play. | Via ClusterRegistry. | Ship when a cloud-dependent mode ships. |
| **LANTransport** | Local-network play. | mDNS. | Defer until a LAN mode ships. |
| **OffgridTransport** | Offgrid appliance. | mDNS / Tailscale. | Defer until offgrid appliance ships. |

### §8.3 Channel structure

Messages route through named channels: `lobby/{identity_sub}`, `library/{identity_sub}`, `mode/{mode_id}/{session_id}`, `canon/{book_slug}/{chapter_slug}`. Modes may declare additional channels.

### §8.4 Shipping-scope reality for v2

The reviewer caught the contradiction: v2 defers MP for children (Article 14, Article 17), and canonical v2 modes are single-player by design (Book-Beside-Mentor is a solo reading experience). The actual shipping surface at v2:

- `LoopbackTransport` ships (used for in-process scene composition, no real MP).
- `CloudTransport` ships *only* when a cloud-dependent mode ships.
- MP channels (`mode/*`, `lobby/*`, `library/*`) exist as interface but have no active implementation until a second mode demands them.
- Presence, chat, library visits — **deferred**. Not in v2.

This reserves the architectural surface (so the second mode doesn't have to retrofit MP) without building what no one uses.

### §8.5 Stateless cluster rehydration

**Clusters are stateless with respect to the Reader's session state.** If cluster A goes down, cluster B can rehydrate from Olympus-Grid persistence (Mnemosyne + Save + Plutus) without loss.

### §8.6 Sealing

Every message body on an active Transport is sealed via cosmos-logos v2. Intermediate hops see routing metadata only.

### Promises

- Transport is a day-one *interface* commitment.
- The *shipping* surface at v2 is Loopback only (plus Cloud when a mode demands it).
- Transport is pluggable; four backends specified.
- Clusters are stateless for Reader session state; rehydration is always possible.
- Full MP surface (presence, chat, library visits) ships when a mode requires it, not speculatively.

---

## Article 9 — The Agent Bridge

The pantheon is reachable from every mode through one interface. Routing (OG-routed, direct-BYOK, curated Margin Notes for under-13) is a shell concern; modes see only the god and get the god's voice back.

### §9.1 The interface

```csharp
public interface IAgentBridge
{
    IAgentClient Resolve(string god_id);
    IAgentClient ResolveMentor(SceneContext context);
    Task<Provenance> GetLastProvenanceAsync(CancellationToken ct);
}

public interface IAgentClient
{
    string GodId { get; }
    AgentPersona Persona { get; }

    IAsyncEnumerable<string> StreamAsync(AgentRequest request, CancellationToken ct);
    Task<AgentResponse> AskAsync(AgentRequest request, CancellationToken ct);
    Task<AudioStream> SpeakAsync(TtsRequest request, CancellationToken ct);
}
```

### §9.2 Routing

Each `IAgentClient` is instantiated by the shell with one of these routing backends:

- **CuratedMarginNotes** — resolves to the Margin Notes bundle for the current scene; no network call, no inference. **Default for under-13 profiles.** Available to all profiles as a complement.
- **OlympusGridAgentClient** — routes via Ares → Hermes → god service. Sealed cosmos-logos envelope. Available to teen and adult.
- **DirectProviderAgentClient** — calls the provider directly using the user's BYOK. Sealed-at-rest BYOK via cosmos-logos v2. Available to teen (if parent-attested) and adult.

**Under-13 profiles may use the live routes only** via Article 17 §17.3a (out-of-band parental consent) OR via a BYOK local endpoint on a parent-supervised device.

Providers' own age-of-use terms are binding. A minor cannot be the Reader-of-record for a BYOK key.

### §9.3 The Mnemosyne contract (memory)

- **Curated route:** no network memory; the Reader's local library state + satchel + cause determine which curated notes trigger.
- **OG-routed:** mentor conversations persisted to Mnemosyne, keyed by `(reader_identity_sub, god_id)`, subject to Article 4 §4.6 consent discipline.
- **Direct-BYOK:** local-only unless the Reader opts in to OG sync.

### §9.4 Persona envelope

The god's persona travels with every request; system prompt injected by the shell at the boundary, not by the mode.

### §9.5 Provenance

Every live agent response carries a provenance block: god_id, provider name, byok_used, location_class, turn_correlation_id, turn_duration_ms, tokens_in, tokens_out. **Model names are inspection-only and not surfaced to Readers**; the "Powered by" chip shows the god and the location class, not the specific model.

Curated-route responses carry: god_id, note_id, author (Scribe + Steward signature chain), bundled_in (book + chapter).

### §9.6 Cost accounting

OG-routed per-turn inference costs are accounted against infrastructure. **The tithe is on transactions only, not per-turn** (Article 12). The per-turn framing in v0.1 was a contradiction with Article 12 and remains removed.

### §9.7 Local LLM support

A direct-BYOK endpoint may point at `http://localhost:11434` or a Tailscale-reachable home server. iOS 26+ on-device LLMs (when available) count here.

### §9.8 Privacy of AI interactions

- Raw BYOK key never logged.
- Message bodies to AI providers not telemetered to Omens.
- Mentor conversations persisted to Mnemosyne are encrypted at rest per-Reader.
- For under-13 live calls (if enabled via §17.3a), Apple Guideline 5.1.2(i)-level consent disclosure is surfaced on every cloud call.

### Promises

- Every god is reachable from every mode through one interface.
- Under-13 default routing is Curated Margin Notes.
- Live routing (OG or BYOK) is available to adult and teen, and to under-13 only via §17.3a.
- Model names are not surfaced to Readers.
- The tithe is on transactions only.
- Minors cannot hold BYOK keys.

---

## Article 10 — The Cutscene Architecture

The existential hook is a mentor behavior; the cutscene architecture amplifies it. Cutscenes are the pre-rendered (or Ren'Py-style, or animated-2D) carriers that make specific mentor-recognition moments cinematic, but they are not themselves the hook. The hook is the mentor knowing you.

### §10.1 Why out-of-engine

Three reasons:

1. **Fidelity ceiling** — some atmospheres exceed Godot's engine rendering.
2. **Iteration independence** — cutscenes can be authored, revised, localized without a shell rebuild.
3. **Platform fluency** — iOS AVPlayer with hardware video decode is a solved problem.

### §10.2 The manifest

A cutscene is a JSON manifest under `content/cutscenes/<id>.json` declaring: renderer, sources, subtitles, audio tracks, default language, duration, skip policy, on_complete action, trigger list, signing.

### §10.3 The renderer interface

| Renderer | Content | Platform surface |
|---|---|---|
| `video` | mp4/HEVC, mp4/h264 | iOS AVPlayer, macOS AVPlayer, Android MediaPlayer, Godot VideoStreamPlayer on web |
| `comic` | Sequence of PNG/JPG images with per-page timing + optional narration | Godot CanvasLayer |
| `renpy` | Dialogue + character sprites + choice branching | Godot scene |
| `animated-2d` | Spine / DragonBones skeletal animation + voice track | Spine Godot runtime |

### §10.4 Hook recipes (when cutscenes fire)

Cutscenes amplify the mentor behaviors that are the actual durable hooks:

| Moment | Behavior being amplified | Cutscene role |
|---|---|---|
| **The brand hook** | First launch; introduce the Reader to the Library | Opening cinematic — atmosphere, tone, voice |
| **The mentor-knows-your-name** | Athena recognizes the Reader via curated Margin Notes referencing prior reading, or (for adults) via Mnemosyne-backed live context | Quiet beat cutscene between mentor and Reader |
| **The satchel opens** | Cross-book item use (bounded by §11.5a fidelity rule) | Short reveal cutscene |
| **The first trophy** | A trophy mounts to the wall | Brief celebration |
| **The pledge quarterly report** | The quarterly audit is published | Short recap; aggregate cause-vote outcome shown |

Hook recipes are curated by the Steward.

### §10.5 Skip, subtitle, language, accessibility

Every cutscene supports skip (default always-allowed), subtitles (per language), audio language switching, accessibility overlays.

### §10.6 The iOS AVPlayer bridge

The shell's `CutscenePlayer` service bridges to native AVPlayer on iOS for `video` cutscenes.

### §10.7 Steward handoff

Cutscene *production* (what the opening cinematic depicts) is the Steward's domain. The shell's job is the architecture.

### Promises

- The existential hook is a mentor behavior; the cutscene amplifies it, does not carry it.
- Cutscenes are out-of-engine by architecture.
- The `video` renderer is first-class on iOS via native AVPlayer bridge.
- Every cutscene is skip-aware, subtitle-aware, language-aware, accessibility-aware.
- Hook moments amplify mentor behaviors, not replace them.
- Every cutscene is signed and verified at play time.

---

## Article 11 — The Canon

The canon is the content trunk. Universe → Book → Chapter → Scene, with **Margin Notes** as a new first-class canon content type (v0.3).

### §11.1 The four-plus-one levels

- **Universe** — a canonical narrative world hosting one or more books.
- **Book** — one published work within a universe.
- **Chapter** — a playable region.
- **Scene** — the playable leaf.
- **Margin Notes** — Scholar-reviewed, Steward-signed commentary keyed to passage line ranges. The mentor's authored voice. Primary mentor surface for under-13 profiles.

### §11.2 Source-text fidelity (Immutable 4)

Every quoted line comes from an approved public-domain translation. No LLM freestyles source text under attribution. The content layer enforces: a scene's `source_text_quotes[]` entries resolve to attributed entries in `assets/source_texts/MANIFEST.md`.

### §11.3 Approved translations

The canonical list is maintained in `assets/source_texts/MANIFEST.md`. Additions require Scholar review.

### §11.4 Age-rating

Every scene declares `minimum_age`. The shell's `CanonCatalog` filters by Reader age. Content **above** the Reader's declared age is filtered out; content **at or below** is accessible.

### §11.5 Cross-book pollination (the soul of the game)

Items in `content/items/*.json` declare `cross_book_uses[]`. Example using the v1 Trojan Torch (already in `content/items/trojan-torch.json`):

```json
{
  "id": "trojan-torch",
  "name": "Trojan Torch",
  "kind": "trophy",
  "book_origin": "aeneid",
  "cross_book_uses": [
    { "book": "odyssey", "scene": "cyclops-cave", "interaction": "illuminate", "target": "polyphemos" }
  ]
}
```

(The v0.1 Medusa's-head example attributed her origin to the Aeneid in error — she belongs to the Perseus myth cycle within the broader Greek tradition, not to the Aeneid. The Trojan Torch is a canonical v1 item that properly belongs to the Aeneid.)

### §11.5a Fidelity rule for foreign trophies

When a trophy from Book A is brought into a scene from Book B, the following discipline applies:

**A foreign trophy MAY:**
- Add a visual (the trophy renders in the scene even if not used).
- Offer an **optional interaction** that is marked as alternate / side-path.
- Unlock a **side-scene** not in the authored main spine of Book B.
- Change a Reader's reflection or dialogue options.

**A foreign trophy MAY NOT:**
- Replace or short-circuit a canonical event. Petrifying Polyphemus with Medusa's head does NOT substitute for the blinding; the blinding remains the canonical event of Book 9. An optional alternate-ending side-path is permitted; the main spine is preserved.
- Modify a quoted source-text line.
- Appear in a scene where the host-book's authored pantheon has no cross-canon equivalence with the trophy's origin (Immutable 5).
- Be referenced as if it were part of Book B's own canon (attribution-fidelity preserved).

The design pattern: cross-book items are *lenses* or *side-doors*, not substitutes for the canonical spine.

### §11.6 Mentors inside books (per §4.3)

The in-book mentor is a figure *within* the book's own narrative, not the author of the book. See §4.3 for the authoritative list. Highlights:

- **Odyssey** — Athena.
- **Aeneid** — Venus, Mercury, Anchises, the Sibyl of Cumae (Juno is adversary, not mentor).
- **Inferno / Purgatorio** — Virgil.
- **Paradiso** — Beatrice.
- **Mahabharata (Bhagavad Gita)** — Krishna.
- **Gospel of Matthew** — Christ as teacher; the Reader is a disciple, not Christ (Article 3 §3.4).

### §11.7 Canonical vs user-authored

Canonical books are authored by the Steward and Scholar-reviewed. Steward-authored originals (title pending Steward decision for the former "*The Crucible*" working title, which conflicts with Arthur Miller's 1953 play; see Appendix B) are released under the Constitution's dual-license (Immutable 6).

User-authored books are data-only (Article 7 §7.8), go through Guild review before entering the canon, otherwise remain in the author's personal canon.

### §11.8 The muse pipeline

```
Scene selected → Mnemosyne (StoryManifest) → Atlas (3D world) → Apollo (soundtrack + narration) → Athena / book-mentor present → player walks the world
```

For under-13 profiles reading a Reader-category mode, the pipeline resolves mentor presence via curated Margin Notes rather than live inference.

### §11.9 Margin Notes — authored mentor voice

Margin Notes are Scholar-reviewed, Steward-signed authored commentary that surfaces contextually as the Reader reads a book. They are the primary mentor surface for under-13 profiles (Article 3 §3.2) and a universally-available complement for teens and adults.

**Shape:**

```
content/books/<book>/margin_notes/<chapter>.json
```

Each file contains an array of notes:

```json
{
  "mode_id": "book-reader",
  "book": "odyssey",
  "chapter": "09-the-cyclops",
  "notes": [
    {
      "id": "note_09_001",
      "lines": "375-394",
      "god": "athena",
      "voice_register": "homeric-formal",
      "text": "This is where Odysseus names himself 'No-one' — the cleverness I honor in him. Do you see how a name can be a shield?",
      "triggers": {
        "satchel_contains": [],
        "books_read": [],
        "cause_chosen": null
      },
      "age_minimum": 6,
      "signing": { "signer": "steward:@alchemisthomer", "signature": "ed25519:..." }
    }
  ]
}
```

**Authoring:**
- Mentor Steward track authors the notes (Article 5 §5.3).
- Scholar review for fidelity.
- Steward signs the file.
- Bundled with the book at install OR fetched via Canon API for DLC books.

**Trigger conditions:**
Notes can activate on passage-position (primary) and on Reader-state conditions (`satchel_contains`, `books_read`, `cause_chosen`). The pantheon knows the Reader through authored conditional branches, not through live inference.

**Fidelity:**
- Notes never quote source-text they haven't retrieved from an approved translation.
- Notes are in the god's voice register but are not generated at runtime.
- Notes may reference the Reader's library state (books read, trophies carried) to create recognition moments.

**Age-gating:**
Each note has its own `age_minimum`. Under-13 profiles see only age-appropriate notes.

**Economics:**
Zero per-turn inference cost. Notes are authored once, pay royalties to their Scribe / Mentor-Steward authors per Article 13 attribution.

### §11.10 Canonical scene short-circuit

A scene may declare `canonical_scene_path` pointing at a hand-authored Godot `.tscn`. When set, the muse pipeline is bypassed; the shell transitions to the authored scene.

### Promises

- The four-plus-one hierarchy is permanent: Universe → Book → Chapter → Scene, with Margin Notes keyed to passages.
- Source-text fidelity is Immutable 4.
- Age-rating is enforced at the catalog layer.
- Cross-book pollination is bounded by §11.5a: foreign trophies may add or unlock side-paths, not rewrite canonical events.
- Mentors inside books are figures within the narrative, not the book's author (per §4.3).
- **Margin Notes are the primary mentor surface for under-13 profiles.**
- User-authored content is data-only; Steward-originals under dual-license.

---

# PART III — ECONOMY & SOCIAL CONTRACT

## Article 12 — Shells, Tithe, and Plutus

The shell is the OS; shells (🐚) are its credit. Every AI turn, every content unlock, every cosmetic, every mode purchase runs through the wallet. Seven percent of every real-money transaction is a developer pledge to a cause the Reader chose.

### §12.1 Shells

Shells are the in-game currency. Earned through:

- Signup grant.
- Subscription tier monthly refill.
- Promo codes.
- Completing chapters (first-time bonus per chapter).
- **Deterministic** play rewards — specified rewards for specified actions. No randomized paid-currency drops (Immutable 9).
- User-authored (post-v3.x Guild-approved tier) mode payouts.

### §12.2 The tithe — as a quarterly pledge

The tithe is structured as a developer pledge, not an in-app donation route. Our reading of Apple Guideline 3.2.2(iv) is that developer pledges from own-revenue to contracted charities do not fall under the "fundraising-within-the-app" prohibition that the Guideline constrains; **this is our reading pending counsel confirmation and App Review experience** (see Appendix B).

**The architecture:**

- **Pledge, not routing.** The developer entity (Olympus-Foundation; entity structure LLC-vs-501(c)(3) open per Appendix B.B) pledges 7% of gross receipts from Omens-produced revenue, paid quarterly from the entity's own funds to contracted charities.
- **Reader's cause is a vote.** The Reader's chosen cause from the Cosmic 7 votes the direction of the aggregate pledge across all Readers; it is not a per-transaction donation.
- **Not a user-to-charity transfer inside the app.** The Reader buys a subscription or unlock from the developer; the developer, from its own income, makes a charitable contribution.
- **Published audit.** The pledge ledger is published quarterly: aggregate cause splits, specific charity names, dollar amounts, cryptographic signature. The audit is the public commitment.
- **Immutable constant.** `TitheMath.RatioPpm = 70_000` (7.0000%). Banker's rounding on the cent boundary. The leftover accumulator closes sub-cent drift. The math pins are in code + tests per Immutable 2.
- **One tithe base: the transaction.** Tithe is on real-money transactions only.
- **State-law compliance (open).** ~20 U.S. states regulate commercial co-venture promotions. Written agreements with each named charity are the baseline. See Appendix B.
- **Entity structure (open).** The question of whether an LLC or Olympus-Foundation (501(c)(3) status pending verification) is the App Store seller affects self-dealing questions. See Appendix B.

### §12.3 The Cosmic 7 causes

The Reader chooses one of seven causes at onboarding:

- **Oceans** 🌊
- **Water** 💧
- **Food** 🍎
- **Healthcare** 🏥
- **Shelter** 🏠
- **Education** 📚
- **AI for Those in Need** 🤝

Each cause maps to one or more verified charities that the developer contracts with off-platform (see §5.5). Charities are selected by the developer entity; Apple's in-app charity-approval process is not invoked because the pledge is developer-to-charity, not user-to-charity routed through the app.

The Reader may change their cause; changes apply forward, not retroactively.

### §12.4 BYOK and the tithe

BYOK does not change the tithe base. The tithe is on real-money transactions with the developer entity. A BYOK user who pays OpenAI directly has not transacted with the developer for that inference; the developer's pledge applies to subscription and unlock dollars flowing to the developer, not to third-party-provider dollars.

### §12.5 Subscription tiers — structure, prices derived

Monthly tiers are structured as sea-themed brackets; specific prices are derived from inference-cost economics and published once modeled:

- **Free** — signup grant only.
- **Beachcomber** — entry tier.
- **Tide** — mid tier.
- **Reef** — upper tier.
- **Abyss** — top tier; **capped at a fair-use multiplier of Reef** (prevents unbounded cost to the developer; exact cap published with the economic model).

**v0.3 explicitly removes specific dollar numbers from the tier table**; the numbers in v0.2 were extrapolations without a real-cost model. A grounded mentor turn with Mnemosyne memory costs the developer specific amounts that must be measured; tier pricing cannot be locked before that measurement. See Appendix B.

The tier naming (sea-themed, matching TurtleShell precedent) is brand-canonical.

### §12.6 Plutus is the wallet of record

- Shell balance is server-authoritative.
- Billable events emit to Plutus.
- The client gates spend on cached quota; the server enforces on debit.
- Discrepancies resolve in favor of the server.

### §12.7 Receipts — reflecting the pledge, not per-transaction routing

Every purchase surfaces a receipt showing the purchase's split, with the tithe framed as the developer's pledge, not as the Reader's donation:

```
Beachcomber subscription          $4.99
    Apple platform                $1.50
    Olympus-Foundation (net)      $3.49

The developer entity pledges 7% of gross receipts quarterly to
Cosmic 7 charities. Your chosen cause — Education — votes the
aggregate direction of that pledge. The full quarterly audit is
at: olympusfoundation.org/audit/<quarter>
```

**No "your $0.35 went to Education" language.** The $4.99 is the Reader's purchase from the developer; the subsequent charitable contribution is the developer's act, directed by the aggregate cause-vote.

Receipts are stored permanently per-Reader and queryable from Settings → Wallet → History.

### Promises

- Shells are the OS credit; no randomized paid rewards.
- The 7% tithe is a developer pledge, paid quarterly from Olympus-Foundation's own funds.
- The 3.2.2(iv) framing is **our reading pending counsel and App Review**.
- The Reader's cause is a vote directing the aggregate pledge, not a per-transaction donation.
- Tithe is on transactions only.
- Subscription tier names are brand-canonical; prices derive from inference-cost economics (not published in this document).
- Abyss is bounded by fair-use cap.
- Receipts frame the tithe as the developer's pledge, not the Reader's donation.
- State commercial co-venture laws, the LLC-vs-Foundation entity question, and Apple's eventual App Review posture are open and require counsel.

---

## Article 13 — Kleos

Kleos (κλέος) is the Greek word for the fame that propagates by being remembered for acts of consequence. In Omens, **kleos is the attribution model for the creator economy** — not a public ranking.

### §13.1 The creator pool

Every real-money transaction splits, after platform tax and after the tithe pledge is accrued:

- **7% charity pledge** (accrued by developer for quarterly payment)
- **Platform tax** (Apple 15-30%, Google 15-30%)
- **Creator royalty pool** (benchmark reference: Fortnite's 40%; **Omens's specific share is derived from the full economic model**, not asserted)
- **Remainder to Olympus-Grid infrastructure**

The 40% figure is a *benchmark reference*, not a lock. The actual share is derived from the full economic model (inference costs, hosting, team salaries, moderation operations when they exist) and may be different. See Appendix B.

### §13.2 Contributor tracks

Each of the eight Guild tiers (Article 5 §5.3) is eligible for the creator pool. Weighting defaults are role-specific.

### §13.3 Attribution

Every play session is decomposed into attribution events. Each event points back to one or more contributors via the content file's `credits[]` field. Shares per contribution sum to ≤1.0 (CI-validated).

**Margin Notes authorship** — a new attribution event category introduced in v0.3. Mentor Stewards who author curated Margin Notes receive attribution for every Reader-session where their notes trigger.

### §13.4 Royalty computation

Monthly, Plutus processes the attribution ledger. Payouts trigger at threshold.

### §13.5 Kid-contributor protections — payment deferred, accrual open

Contributors under 13 require parent co-sign on first contribution. **Royalty payout to minors is deferred entirely** at v2; labor and tax law in the minor's jurisdiction governs eligibility. Attribution accrues; **whether accrued-but-unpaid royalty is itself a legal obligation requires counsel review** (see Appendix B). Omens does not ship a minor-payout surface until counsel has cleared both payment AND accrual.

### §13.6 No public kleos ranking

Kleos is an internal attribution registry. **Not** a public leaderboard, discovery-ranking signal, engagement metric, or social-visibility feature.

Rationale:
- Public ranking rewards whoever arrived first.
- Public ranking invites gaming once money is attached.
- Public ranking of child contributors is a child-safety concern.

### §13.7 The tithe-before-payout invariant

The 7% developer pledge is pre-applied upstream. Contributors receive their creator-pool share without the pledge reducing their share.

### Promises

- The creator pool share is a benchmark reference subject to real-cost calibration.
- Attribution is per-content-file via `credits[]`.
- Margin Notes authorship is an attribution event category.
- Kid-contributor payouts are deferred; **whether accrual itself is a legal obligation is a counsel-open question**.
- **No public kleos ranking.**
- The developer pledge does not reduce the creator pool.

---

## Article 14 — Multiplayer as First-Class (Interface, Not Shipping Surface)

Multiplayer is a day-one shell **interface** commitment, so the architecture doesn't require retrofit when a second mode demands it. It is **not** a day-one shipping commitment — v2's canonical modes are single-player, and the shipping multiplayer surface defers until a mode needs it.

### §14.1 The commitment

Every mode manifest declares its multiplayer shape (Article 7 §7.7). Even solo modes declare `"shape": "solo"` **with a one-sentence note explaining why not MP** — so "solo" is a positive declaration, not a default.

### §14.2 The v2 shipping surface

v2 ships:

- The Transport interface (Article 8), so modes CAN declare MP shapes.
- `LoopbackTransport` for in-process scene composition.
- `CloudTransport` only when a cloud-dependent mode ships in v2.

v2 does NOT ship:

- Presence.
- Direct messages between Readers.
- Library visits.
- Cross-mode visibility.

These are reserved features (Article 8 §8.2). They ship when a mode demands them and the age-and-safety discipline (Article 17) supports it.

### §14.3 Mode-level replication contracts

When a mode that requires MP is built, it owns its own replication (schema, authority model, reconciliation). The shell provides the transport channel; the mode defines the protocol.

### §14.4 Cross-mode visibility

Reserved. Not in v2. When shipped: privacy-gated; disabled for under-13 profiles.

### §14.5 Scaling bounds

Each mode declares `multiplayer.max_participants`. The shell enforces.

### §14.6 Network resilience

- Session rehydration on cluster failover (Article 8 §8.5).
- Replay from last acknowledged sequence number on reconnect.
- Graceful degradation to solo mode if transport unavailable.

### Promises

- Multiplayer is a day-one *interface* commitment.
- The *shipping* surface at v2 is scoped to modes that actually need MP (currently: none).
- Solo is a positive declaration with a manifest note, not a default.
- When MP ships, under-13 profiles do not have presence, direct message, library visits, or cross-mode visibility.
- Modes own their replication contracts on top of shell Transport.

---

# PART IV — SOVEREIGNTY

## Article 15 — Local-First, Offline, Offgrid

Local-first is the default stance. Online is an enhancement, not a requirement.

### §15.1 The install guarantee

The `.ipa` ships with:

- The shell and all kernel services.
- A minimum canonical catalog (Odyssey + Aeneid at minimum).
- At least one bundled mode.
- **Margin Notes for bundled books** (Article 11 §11.9) — primary mentor surface for under-13 profiles.
- The intro cutscene.
- A bootstrap data layer so no network call is required for first launch.

A Reader on an airplane with no connectivity, no account, no sync — can open the app, watch the intro, open a bundled book, read it with the curated margin notes. Nothing is locked behind cloud.

### §15.2 Offline mentor behavior

- **Children (under-13 profiles):** curated Margin Notes serve the mentor surface entirely; no network required.
- **Adults and teens, online:** OG-routed or BYOK-direct live mentor.
- **Adults and teens, offline:** local LLM endpoint if configured; otherwise curated Margin Notes (which are also available to them as a complement).

### §15.3 Save state

- **Local save** is primary.
- **Cloud sync** is opt-in. For under-13 profiles, parent-gated.

### §15.4 Sovereign AI settings

Per-god routing choice, accessible from Settings → Sovereign AI (adult and teen accounts). Under-13 profiles inherit the parent's Sovereign AI settings; all live routes default off per Article 17 §17.3.

### §15.5 Offgrid mode

The Turtleshell-offgrid appliance bundles the full Omens shell, the Olympus-Grid pantheon running locally, a local LLM, and LAN multiplayer via LANTransport. The developer's charitable pledge is accounted on a published off-platform ledger; **offline transactions accrue to the ledger when offgrid sales complete, and reconcile with the central pledge ledger on next online sync.**

### §15.6 Graceful degradation

When connectivity is partial: catalog browsing uses last-fetched local cache; mentor turns use curated Margin Notes (always available) and local LLM if configured; MP stays Loopback or LAN only; **cause-vote preferences accrue locally and sync on reconnect** (the Reader's vote for the aggregate pledge is a local setting that syncs; no money moves offline).

### §15.7 The bounded upstream dependency

Omens depends on Olympus-Grid as its identity and economy substrate. This dependency is explicit and bounded:

- Identity is Olympus-Grid (Salesforce-backed at substrate level, per the glossary).
- Economy of record is Olympus-Grid (Plutus).
- Mnemosyne memory is Olympus-Grid-hosted when cloud-sync is on.

This is the preamble's "freedom from tyranny" clause read correctly: what the Reader touches directly is theirs; what the system depends on is bounded, named, and documented. The 2.7 refactor of Olympus-Grid is tracked separately.

### Promises

- Omens works fully offline for all Reader age brackets (children via curated Margin Notes; adults/teens via local LLM or curated as fallback).
- Sovereign AI settings allow per-god routing (adult and teen only).
- Offgrid appliance mode is a first-class deployment.
- Cause-vote preferences accrue locally and sync; no money moves offline under the pledge model.
- Graceful degradation is architectural.
- The upstream dependency on Olympus-Grid is explicit, bounded, and documented.

---

## Article 16 — Content Provenance and Signing

Every piece of content Omens loads is signed. Signatures are verifiable against a trust chain rooted at the Steward. Unsigned content does not load.

### §16.1 What is signed

Mode bundles, cutscenes, canonical books (chapters, scenes, Margin Notes), canonical assets, translation files, god persona manifests, the Constitution itself (when ratified).

### §16.2 The trust chain

Four tiers of signing authority:

- **Steward root** — signs the Constitution, canonical modes, canonical books, god personas, the charity list, Margin Notes.
- **Guild maintainers** — delegated, Steward counter-signed.
- **Scholar** — delegated for source-text decisions.
- **User** — Reader's Olympus-Grid identity key, for personal canon (post-v3.x).

All keys are Ed25519. The Steward's public key is burned into the shell's binary at build time; subordinate keys verify against Steward attestation.

### §16.3 Verification

At content load time, `Provenance` parses the signature block, resolves the signer's public key via the trust chain, verifies the signature, rejects on failure.

### §16.4 Revocation

A key may be revoked by the signing authority above it. Revocation is propagated through Olympus-Grid's revocation endpoint. Content signed by a revoked key is refused at load time unless it was signed *before* the revocation (Steward's signed timeline resolves disputes).

### §16.5 Root-key rotation — pre-committed next-key protocol

The Steward's root signing key rotates at least every 36 months (Immutable 15 / §5.6).

**Pre-committed next-key protocol:**
- At all times: current root private key is in use; next root public key is already published (sealed in the Provenance service).
- Rotation reveals the sealed private portion of the next key and signs an attestation.
- A compromise cannot preempt rotation because the next-key material is already publicly committed.

**Offline recovery key** (per §5.6):
- Air-gapped, geographically separated.
- Can rotate out a compromised chain even if the current root is lost.

**Emergency rotation protocol:**
- Within 48 hours of detected compromise.
- Outgoing root (or recovery key) signs rotation attestation.
- Subordinate Guild and Scholar keys counter-sign.
- Provenance publishes.

### §16.6 User-authored personal canon

A Reader may author data-only content in personal canon without Guild review. Signed by the Reader's identity key; visible only to the Reader and explicitly-shared friends. Does not enter the canonical index unless submitted and approved.

### §16.7 Apple App Store compliance

The signing chain is the compliance story: canonical content is Steward-signed; Guild-approved content is Guild-signed and Steward-counter-signed; personal content is user-signed and not public-visible.

### Promises

- Every piece of canonical content is signed.
- Unsigned content does not load.
- The trust chain roots at the Steward.
- Root-key rotation uses a pre-committed next-key protocol.
- An offline recovery key provides an out-of-band path.
- Emergency rotation is 48-hour.
- User-authored personal canon is signed by the user's identity key.

---

## Article 17 — Privacy and Child Protection

Omens's primary audience is children. The privacy and child-protection commitments are stronger than regulatory minimums and are architectural, not policy.

### §17.1 No advertising (Immutable 8)

No ads, ever, of any kind, in any mode, on any surface.

### §17.2 No third-party data flows (Immutable 10)

- No third-party analytics.
- No third-party crash reporting without consent.
- No third-party chat SDKs.
- No data broker integrations.
- No training data use. Reader inputs to mentor AI are not used to train any model without the Reader's explicit, specific, revocable, per-training-run consent.

### §17.3 Under-13 architecture — the margin-notes primary path

For Readers under 13 years of age:

- **The adult holds the Olympus-Grid account.** The child is a local profile under the adult's account.
- **Curated Margin Notes (Article 11 §11.9) are the primary mentor surface.** Pre-generated, Scholar-reviewed, Steward-signed. The child experiences Athena's voice in the margins as authored content.
- **Chat is disabled.**
- **Cloud memory sync is disabled** (local on-device memory may accumulate; it does not sync up).
- **Social presence is disabled** (no library visits, no cross-mode visibility, no "friends are playing").
- **Live LLM mentor is disabled by default.** It may be enabled only via (a) a BYOK local endpoint under parent supervision, OR (b) per-session out-of-band parental consent (§17.3a).
- **BYOK keys** are held under the parent's account; provider age-of-use terms are binding.
- **Royalty payouts** are deferred (Article 13 §13.5); accrual-as-obligation is counsel-open (Appendix B).

### §17.3a Out-of-band parental consent (specification)

Where the under-13 experience allows a parent to enable a live-mentor feature, consent cannot be collected via a prompt on the child's device. The mechanism:

- **Separate device OR separate browser session.** Parent signs in to the parent-dashboard web app on a different device (or a signed-in browser on their own laptop). Consent is recorded against the parent's account, not the child's device.
- **Per-session scope.** The grant covers one Mentor session, not a blanket enablement.
- **Receipts.** Parent receives an email receipt of each session's AI provider, approximate token count, and time; revocation link included.
- **Revocability.** Parent can revoke at any time; current live session ends on next turn.
- **Audit log.** The parental dashboard shows all granted sessions and their outcomes.

A tap on the child's device alone never activates a live-mentor path.

### §17.4 Data residency and the Reader's data

- **On-device by default.**
- **Cloud sync opt-in.** Per-slice control. Parent-gated for under-13.
- **Deletion.** Full account deletion is a single button; removes all server-side state within regulatory time limits. Parental-right deletion for minors is honored without question.
- **Export.** The Reader (or parent) may export their data as a signed JSON bundle any time.

### §17.5 Mentor safety rails

- Athena never gives medical advice. Medical questions route to Asclepius with safety overlays.
- Asclepius never prescribes, never diagnoses, never continues a distress thread. A disclosing child is **routed to a parent/guardian or an age-appropriate professional / crisis resource** (not shut down, not continued). The exact language and routing path is co-designed with child-safety counsel.
- Mentors never solicit personally identifying information from a child.
- Mentors never engage in sexual content, violence beyond the source-text canonical level, or self-harm discussions beyond the safe-routing described above.
- Every mentor system prompt includes a layer-0 safety preamble enforcing the above.
- **Margin Notes (the primary under-13 mentor surface) are pre-reviewed by Scholars for safety; they carry no safety-at-runtime risk because they are authored data.**

### §17.6 Chat moderation

Chat between Readers where one participant is under 13 is **not shipped at v2**. The architecture:

- Shipping minor chat requires a staffed safety operation. Omens does not have staff. The feature does not ship until it does.
- Adult-to-adult chat is sealed end-to-end (Article 8 §8.6).
- If minor chat ever ships, it is on-device content-safety scanning *before send*, with no plaintext leaving the device.
- Reporting and blocking from every surface are present at v2; chat is simply absent for minors.

### §17.7 User-authored content safety

Every user-authored submission runs: automated content safety scan on submission; reviewer gate before community visibility; report / takedown flow; takedowns within 24h pending review.

### §17.8 Kid-contributor protections

- Parent co-sign on first contribution.
- All public communication at a kid contributor is adult-moderated.
- No personal information solicited or displayed.
- **Royalty payouts to minors are deferred** (Article 13 §13.5); accrual-as-obligation is counsel-open.

### §17.9 Transparency

Readers (and guardians, for minors) can view:

- Every billable event their Reader fired.
- Every live mentor conversation (adult/teen) with full transcripts; Margin Notes triggered for the child, by passage.
- Every piece of content they created.
- The aggregate cause-vote the Reader has contributed to.
- Every third-party AI provider used via BYOK.

### Promises

- No ads, no third-party data flows, no training on Reader inputs without specific consent.
- Under-13 Readers are local profiles under an adult account; chat, cloud memory, and social presence disabled.
- Under-13 mentor surface is curated Margin Notes by default.
- Out-of-band parental consent (§17.3a) is required for any live-mentor path.
- Mentors have safety rails; Asclepius routes distress to parent/guardian/professional.
- Minor chat is not shipped at v2.
- Kid-contributor royalty payouts deferred.
- Transparency: every Reader (or guardian) can see everything about their own Reader.

---

# PART V — REACH

## Article 18 — Accessibility and Age-Inclusivity

Omens is a game for children (primary) and the people who read alongside them (secondary). Accessibility is reach.

### §18.1 Font scaling

Every UI surface respects system font scale. Omens's own font scale slider in Settings (0.5× — 3.0×) overrides and multiplies.

### §18.2 Dyslexia-friendly fonts

OpenDyslexic or comparable font as alternative on every text surface.

### §18.3 Screen reader support

- VoiceOver (iOS) + TalkBack (Android) hooks on every interactive element.
- Semantic labels.
- Alternative audio tracks for cutscenes.
- Mode makers required to provide screen-reader support; shell validates.

### §18.4 Color-blind palettes

- Default, deuteranopia-safe, protanopia-safe, tritanopia-safe, high-contrast.
- Visual indicators never depend solely on color.

### §18.5 Reading-level adaptation

Source-text quotes retain original register (Immutable 4). Mentor Margin Notes are authored per age-bracket (notes include an `age_minimum`; higher-age notes are not triggered for lower-age Readers).

### §18.6 Age-gated content

Content **above** the Reader's declared age is filtered out of browsing. Content **at or below** the Reader's declared age is accessible. Under-13 Readers cannot elevate their own age bracket; parental dashboard controls this.

### §18.7 Multi-language

- UI strings fully localized per language.
- Source-text quotes use the source language's approved translation; if no approved translation exists for the Reader's language, the English approved translation is shown with a note.
- Mentor dialogue (live) is generated in the Reader's language where the mentor's underlying LLM supports it.
- Mentor Margin Notes (authored) are translated by Scholars into supported languages; untranslated notes show in English with a note.
- Greek, Latin, Sanskrit, and other source-language tracks are available for Readers studying those languages.

### §18.8 Motor accessibility

Every action available via a modifier gesture is also available via a tap-only path. Modes declare motor accessibility class in their manifest.

### Promises

- Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation are shell services.
- Age-gating filters above-age content.
- Multi-language support is first-class; source-text quotes respect translation fidelity; Margin Notes are translated per Scholar review.
- Motor accessibility is required of every mode.

---

## Article 19 — Forward Compatibility

Omens must survive ten years.

### §19.1 Save format versioning

Every save carries a `schema_version`. The shell migrates every prior schema version to the current one, forward-only. A newer save does not load on an older shell.

### §19.2 Canon schema versioning

Content schemas versioned via `$id`. The engine adapter supports the current and N-1 schema versions.

### §19.3 Mode manifest versioning

Every mode declares `minimum_shell_version`. Shell compatibility windows: N-2 major versions minimum.

### §19.4 God persona versioning

Each god's cosmos-logos.json is versioned.

### §19.5 Cluster protocol versioning

Transport protocol is versioned. Clusters support N-1 protocol versions.

### §19.6 Margin Notes versioning

Each Margin Notes file carries a schema version. New trigger conditions require a schema bump; existing notes remain loadable.

### §19.7 Constitutional versioning

This constitution is versioned (Appendix D). Amendments bump version.

### Promises

- Save schema migrations are forward-only and preserved.
- Content schemas (including Margin Notes) support N-1 version compatibility.
- Modes authored against older shell versions remain loadable within the compatibility window.
- Persona and transport protocol versioning is managed.
- The constitution is versioned.

---

# PART VI — DISCIPLINE

## Article 20 — Hard Rules

Beyond the fifteen post-ratification immutables (Article 1), Omens has operational hard rules — rules strictly enforced at code review, CI, or runtime. Violating a hard rule blocks merge, blocks ship, or breaks the build.

### §20.1 The list (v0.3)

1. **No reflection-based JSON on the iOS path.** `Utf8JsonWriter` for writes, `JsonDocument` for reads. (Applies to both C# and GDScript persistence surfaces; the exact rule form resolves with ADR-005 per Appendix B.)
2. **No `JsonContent.Create()` on request bodies to Ares.** `StringContent` with explicit charset. (Applies regardless of shell scripting language.)
3. **No cached JWTs at construction.** Clients take a token provider.
4. **No direct `new Random()` (or GDScript `randi()` outside `RngService`).** All randomness routes through `RngService`.
5. **No reflection-based serialization reintroductions in persistence.** Hand-rolled.
6. **No hardcoded tithe math.** Always through `TitheMath.Split(cents)`.
7. **No ads.** CI scans for forbidden names.
8. **No third-party analytics SDK imports.** CI scans for forbidden dependencies.
9. **No children voice-acted by AI.**
10. **No modern copyrighted translations.** Translations in "License pending" status may not be referenced by a scene.
11. **No cross-pantheon rendering as authorship.** Deity-equivalence across pantheons is permitted; cross-pantheon syncretism inside a single book's narrative is rejected.
12. **No launch-date framing in design decisions.** (Moved from v0.2 Immutable 17.)
13. **No breaking the AGPL (code) or CC-BY-SA (content).** Contributions must not import dependencies with incompatible licenses.
14. **No committing secrets.** CI pre-commit scans.
15. **No `git push --force` to brain.** Enforced by branch protection + PR policy.
16. **No merging with failing CI.**
17. **No skipping integration tests.** Tests marked `Skip` require an attached issue and an expiry date.
18. **No forking Godot.** Omens runs on stock Godot. Engine-level customizations are limited to plugins and addons. (Standing on its own merits; the Mirror-pivot attribution is marked as hypothesis in §22.1 pending the technical-reflections video being watched.)
19. **Build nothing the ecosystem gives.** Default to ecosystem; vendor only what is load-bearing and license-compatible.
20. **No compulsion-tuned mechanics in design.** Streak-shame UI, variable-reward schedules tuned for return, re-engagement-driven notifications are forbidden at design review.

(v0.2 rule 5 — "no bypassing `Party.IsLeaderBody`" — retired because Article 21 throws away the Party system.)

### §20.2 Rule additions

New hard rules are added by Steward sign-off after a validating incident or external review.

### Promises

- Hard rules are enforced at CI, code review, or runtime.
- Violations block merge.
- Rule additions are documented with the incident or review that produced them.
- Hard rules 1-5 are presently written against both C# and GDScript surfaces; ADR-005 may refine language specificity.

---

## Article 21 — What We Keep, What We Throw Away

Omens v2 is a reset. Below is the inventory.

### §21.1 Kept from v1 (precious, migrate)

- **The manifesto** — upstream, untouched.
- **This constitution** — new, uses v1 docs as inputs.
- **Content as JSON** — all 15 universes, 18 books, 346 chapters, 1,038 scenes. Kept.
- **The source-text rules** (`SOURCE_TEXTS.md`). Kept.
- **Approved translations.** Kept.
- **The 7% TitheMath** — `RatioPpm = 70_000`, banker's rounding, leftover accumulator, three pin test cases. Kept at the implementation level; the value lives in Immutable 2.
- **Cosmos-logos protocol knowledge.** Kept.
- **Plutus contract knowledge.** Kept.
- **The intro storyboard** — 23 pages of Koine-and-Homeric Greek. Kept. First cutscene candidate.
- **Character asset work.** Kept.
- **The canon-engine whitepaper** — reference.
- **Audience floor: 13+ at launch, under-13 as child profile under adult account.** Kept and reinforced by Article 3 §3.2 and Article 17 §17.3.

### §21.2 Kept as reference only (study, don't bind)

- **Foundation v1 spec + deltas** — implement incrementally.
- **Combat system spec** — becomes the ARPG-mode design doc.
- **Revenue deltas doc** — Plutus pattern reference.
- **EOS-5.4 sovereign AI brief** — superseded by Article 9.

### §21.3 Thrown away (v1 prototype, replace)

- All v1 scene implementations.
- Current Party/Companion system.
- Current combat autoloads outside the ARPG mode bundle.
- Current HUD.
- SovereignAI v1 plaintext-BYOK storage path.
- `ReaderInventory` autoload.
- `GlobalSettingsModal` monolith.

### §21.4 Thrown away permanently (not replaced)

- The idea that Omens is an ARPG. Omens is an OS internally; a library/books/modes/mentor externally.
- The 7/17 ship-date framing.
- The EOS-X ladder as a progression framework.
- Any plan to fork Godot or embed a second scripting language (Luau) for user-authored modes.
- The public kleos leaderboard.
- The per-transaction "your donation" tithe framing (replaced by the quarterly pledge in Article 12).

### §21.5 Load-bearing lessons from v1 and from Stage 0 R&D

- **Never fork Godot.** The Mirror did, and the team transitioned off Godot in Nov 2024. The specific technical reasons documented in their YouTube video have not yet been extracted; the single-reason-hypothesis of "team-size × fork-burden" is my inference pending the video. Rule 18 stands on its merits regardless.
- **Build nothing the ecosystem gives.** Vendor only what is load-bearing.
- **User-authored content is data-only.** Second scripting runtimes are permanent costs.
- **The mentor behavior is the product; the cutscene is the amplifier.**
- **For children, the mentor is authored (Margin Notes), not live.** The live mentor is the adult extension.

### Promises

- Content, source-text rules, character assets, intro storyboard, 7% math, cosmos-logos knowledge — all kept.
- Foundation v1, combat spec, canon whitepaper — kept as reference.
- All v1 scenes, Party/Companion system, ARPG-specific autoloads — thrown.
- ARPG-as-the-game, Godot-forking, Luau, public kleos ranking, per-transaction tithe framing — thrown permanently.

---

## Article 22 — Reference Projects

Omens v2 is built by **assimilation and integration**, not invention.

### §22.1 Platform / shell architecture

- **The Mirror** ([`github.com/mirror-engine/the-mirror`](https://github.com/mirror-engine/the-mirror), **MIT-licensed** Godot platform) — closest existing shape to the Omens OS framing. Mirror Classic shipped, open-sourced, then its team pivoted off Godot in Nov 2024 to a different engine. **The specific reasons documented in their YouTube "Transitioning from Godot: Thank You and Technical Reflections" video have not yet been extracted; GameFromScratch's coverage (2024) confirms a custom Godot fork existed; the team's own announcement did not single out any one cause.** v0.2's assertion that team-size × fork-burden was the load-bearing reason is my hypothesis, not Mirror's statement. Hard Rule 18 (no forking Godot) stands on its independent merits for Omens's solo-Steward situation.
- **Roblox GDC talks on Luau sandboxing** — engine-as-OS pattern references.
- **Fortnite Creative + UEFN** — scene scoping and user-authored content model.
- **Dreams (PS5) architecture talks** — Media Molecule's deepest platform-for-play design.
- **Minecraft Education Edition** — pedagogical hosting pattern.

### §22.2 Godot plugins / frameworks

- **Dialogic** (MIT) — mature dialogue-system plugin.
- **Godot Steering AI Framework** (GDQuest, MIT) — reusable AI steering behaviors.
- **Spine Godot runtime** — skeletal 2D animation for cutscenes.
- **Godot 4 Multiplayer API** — official MP primitives.

### §22.3 Reference commercial Godot games

- Cassette Beasts, Brotato, Dome Keeper, Ex Zodiac, Lumencraft, Pixelorama, Material Maker.

### §22.4 Open-source Godot project templates

- Official 3D platformer demo, RPG demo.
- Open-source chess, book reader, text adventure projects.

### §22.5 Classical literature games (design reference)

- Hades, Apotheon, Pyre, 80 Days, The Banner Saga.

### §22.6 Interactive fiction engines

- Inform 7, Twine, Ren'Py.

### §22.7 Online courses / docs

- Udemy Godot 4 courses, GDQuest tutorials, Godot official docs, GDC Vault, Supergiant Games postmortems.

### §22.8 Study methodology

Each reference project is read with specific questions. Findings land in `docs/studies/<project>.md`.

### Promises

- Omens v2 is built by assimilation.
- Every architecturally significant subsystem has a documented study of 1-3 reference implementations.
- The Mirror's license is recorded as MIT.
- **Inferences about The Mirror's pivot reasons are marked as hypothesis pending the video.**

---

# PART VII — CHANGE

## Article 23 — Amendment Process

This constitution is a living document.

### §23.1 Who may propose

Anyone may propose an amendment via GitHub issue tagged `constitution:amendment`.

### §23.2 Review

- Guild maintainers review proposals touching their subsystems.
- Scholar review required for Articles 11, 20 proposals affecting source-text or canon.
- Lawyer review required for proposals touching Articles 12, 17, or 18.
- Steward reviews all proposals.

### §23.3 Ratification — the gate (raised in v0.3)

**Ratification cannot occur until all of the following are true:**

1. **At least ten Readers unaffiliated with the Steward, Guild maintainers, or Olympus-Foundation have played at least one mode end-to-end.**
2. **At least three of those Readers have returned for a second session without prompting from the team** (the measurement window is the first 60 days after a Reader's initial session).
3. **The first-mode's margin-notes authoring for at least one bundled book is complete and in-reach of the ten Readers above** (so that the mentor hook is tested, not just the shell).
4. **All open questions in Appendix B that are legal in nature have received counsel review** (even if not fully resolved).

Specific thresholds (ten, three, first-mode-complete) may be revised by Steward decision before the ratification attempt. The principle is: the Constitution's immutables lock *after* they've met reality, not before.

**Before ratification, every article including Article 1 is fully amendable per §1.2.**

**After ratification:**
- Amendments to Articles 2–22 require Steward sign-off.
- Amendments to Appendices require maintainer sign-off and Steward awareness.
- Amendments to Article 1 are extensions and clarifications only.
- Amendments to the Preamble require Steward sign-off and are rare by nature.

### §23.4 Versioning

Patch, minor, and major amendments bump version per standard semver. See Appendix D.

### §23.5 Supersession

An amendment that supersedes a prior commitment documents what was superseded and why. Superseded text is preserved in Appendix D or Appendix E.

### §23.6 The emergency amendment

For child-safety breakage, security vulnerability, or Apple-category compliance failure, the Steward may enact an immediate amendment that patches the affected article. The amendment is normalized through the standard process within 30 days.

### Promises

- Amendments require Steward sign-off for Articles 2-22 (post-ratification).
- **Before ratification, every article including Article 1 is fully amendable.**
- **Ratification requires: ≥10 unaffiliated Readers who played a mode; ≥3 returning unprompted; first-mode margin-notes complete; legal open questions reviewed by counsel.**
- Specific numeric thresholds are Steward-adjustable before ratification.
- Amendments are versioned and change-logged.
- Superseded text is preserved.
- Emergency amendments exist for child-safety and compliance breakage.

---

# APPENDICES

## Appendix A — Glossary

- **Agent Bridge** — kernel service that routes mode AI calls (Article 9).
- **AGPL v3** — GNU Affero General Public License v3, applies to Omens's code.
- **Attribution event** — a decomposed element of a Reader's session pointing back to a contributor (Article 13).
- **BYOK** — Bring Your Own Key. Reader uses their own LLM provider API key (Article 9).
- **Canon** — the four-plus-one content hierarchy (Universe → Book → Chapter → Scene, plus Margin Notes) (Article 11).
- **Cause** — one of the Cosmic 7 charitable destinations; the Reader's cause votes the direction of the developer's quarterly pledge.
- **CC-BY-SA** — Creative Commons Attribution-ShareAlike (proposed for literary content; see Appendix B).
- **ChildSafety** — kernel service enforcing under-13 posture (Article 17 §17.3).
- **Cluster** — a stateless realm hosting the pantheon (Article 8).
- **Cosmic 7** — the seven causes; the 7% tithe; hashtag #i7777.
- **Cosmos-logos** — the sovereign-agent trust protocol.
- **Cutscene** — out-of-engine content injection (Article 10).
- **Guild** — the Scribe community governance structure (Article 5).
- **God** — a system service in the pantheon (Athena, Apollo, etc.) (Article 4).
- **Hook recipe** — a curated moment where a cutscene amplifies a mentor behavior (Article 10).
- **Immutable** — a commitment that cannot be amended after ratification (Article 1).
- **Kleos** — the attribution model for creator royalties; **not** a public ranking (Article 13).
- **Library Hub** — the Reader's home space; the OS home screen (Article 2).
- **Logos** — the Word; the AI-grounding thesis (Article 1 §1.1.12, Preamble).
- **Manifest** — a signed JSON document describing a mode, cutscene, book, etc.
- **Margin Notes** — authored, Scholar-reviewed, Steward-signed commentary keyed to passages; primary mentor surface for under-13 profiles (Article 11 §11.9).
- **Mnemosyne** — memory service (Article 4, Article 9).
- **Mode** — a declarative bundle plugged into the shell; the OS's apps (Article 7).
- **Muse pipeline** — the runtime story engine (Article 11).
- **Olympus-Foundation** — the developer entity (Appendix B.B open: LLC vs 501(c)(3)); publishes the tithe pledge ledger.
- **Olympus-Grid** — the Salesforce-based identity + Apex platform; Omens's bounded upstream dependency (Article 15 §15.7).
- **Pantheon** — the collection of all gods (Article 4).
- **Plutus** — wallet-of-record service (Article 12).
- **Possession** — the Reader's consciousness jumps into a secular hero's body during a book scene (Article 3 §3.4). Distinct from Accompaniment for sacred figures.
- **Accompaniment** — the Reader walks *with* a sacred figure as disciple/companion/witness, rather than possessing them (Article 3 §3.4).
- **Provenance** — signing and verification service (Article 16).
- **Reader** — the player's persistent identity (Article 3).
- **Reader model** — the visual wardrobe for the Reader (Article 3 §3.3).
- **Satchel** — the Reader's cross-mode inventory (Article 3 §3.5).
- **Scribe** — a content-authoring contributor (Article 5).
- **Shell** — the Omens kernel; the OS itself (Article 2, Article 6).
- **Shells (🐚)** — the in-game currency (Article 12).
- **Source-text fidelity** — the immutable rule that quoted text comes from approved translations (Immutable 4).
- **Steward** — the final authority on Omens (Article 5 §5.1).
- **Teen** — Reader bracket 13–17 (Article 3 §3.2); own account, chat enabled with adult-level moderation, parental dashboard optional two-sided opt-in.
- **Tithe** — the 7% developer pledge to the Cosmic 7 causes, paid quarterly from Olympus-Foundation's own revenue (Article 12).
- **Transport primitive** — shell-level multiplayer messaging service (Article 8).
- **Vessel** — a hero the Reader possesses (Article 3 §3.4). Does not apply to sacred figures.

---

## Appendix B — Open Questions

v0.3 updates with resolutions and new questions surfaced by external review 2026-12-03.

### B.1 Resolved or substantively informed

- **B.3 — First-mode choice.** Confirmed Book-Beside-Mentor (working name; see B.H below) per external review. Demonstration bar is **mentor-in-the-margin via curated Margin Notes**, not live LLM.
- **B.4 — The Mirror posture.** Resolved: study hard, don't fork. Mirror-pivot reasons marked as hypothesis.
- **B.5 — iOS mode-code sandboxing.** Resolved to Path C (data-only) **forever**, not fallback.
- **B.15 — Preamble pillar expansion.** Restructured as 5 pillars + 2 derived.
- **B.12 — Kleos board public visibility.** **Removed** (Article 13 §13.6).

### B.2 Still open (highest priority)

- **B.A — Shell scripting language ADR (C# vs GDScript).** Load-bearing. Must land before Stage 1. See ADR-005 (to be authored). Hard rules 1-5 are written to cover both surfaces pending ADR.
- **B.B — Olympus-Foundation entity structure.** LLC or 501(c)(3) as App Store seller. Self-dealing under common control. Legal review required.
- **B.C — State commercial co-venture laws.** ~20 U.S. states regulate "purchases benefit a cause" advertising. Written agreements with each named charity required. Legal review.
- **B.D — AGPL and App Store compatibility.** GPL-family licenses have historically conflicted with App Store terms. Counsel required; possibly CLA for outside contributions.
- **B.E — Non-colliding title for the former "*The Crucible*" working title.** Arthur Miller's 1953 play is still in copyright. Steward-authored original needs a non-colliding title.
- **B.F — Apple's App Review posture on the pledge model.** The developer-pledge-vs-in-app-donation framing (Article 12 §12.2) is our reading of Guideline 3.2.2(iv). App Review has not confirmed. Pre-submission inquiry recommended.
- **B.G — Succession named candidates and protocol.** Article 5 §5.6 is a frame; Steward lodges the sealed amendment with specific successors, legal-estate designee, and cryptographic succession protocol before ratification.
- **B.H — First-mode name.** "Book-Beside-Mentor" is working; "Codex" is a proposed alternative; Steward decides.
- **B.I — CC-BY-SA vs other CC license for literary content.** Steward decides which Creative Commons flavor applies to Steward-authored originals and Guild-contributed canon.
- **B.J — Inference-cost economic model.** Required for subscription tier pricing (Article 12 §12.5) and creator-pool sizing (Article 13 §13.1). Measure first, price second.
- **B.K — Accrual-as-obligation for minors.** Whether accrued-but-unpaid royalties to under-18 contributors (Article 13 §13.5) constitute a legal obligation requires counsel review.
- **B.L — Out-of-band parental consent implementation (§17.3a).** Specific mechanism for the parent-dashboard web app, including auth architecture against the parent's own Olympus-Grid identity.

### B.3 Open for later

- **B.1 — Stewardship succession.** Framed in §5.6; operational specifics in B.G.
- **B.2 — Opening cinematic creative brief.** Steward owns.
- **B.6 — Chess mode's AI opponent architecture.** Stage 4 spike.
- **B.7 — Save schema v1 → v2 migration path.** Trivial for v2.
- **B.8 — Offgrid LAN transport protocol.** Partially addressed.
- **B.9 — iOS 26+ on-device LLM.** Monitor.
- **B.10 — Chat moderation classifier choice.** Deferred — no minor chat at v2.
- **B.11 — User-authored mode discovery UX.** Post-v3.x.
- **B.13 — Charity selection UX (now developer-side).** §5.5 covers the selection process.
- **B.14 — Apple submission timing.** No ship date; timing follows readiness.

### B.4 Factual rechecks

- **Roblox DAU figure.** v0.1 cited 85M; reviewer flagged as stale. v0.3 omits the specific number pending citation.
- **"Anthropic moderation endpoint."** No dedicated endpoint exists. Use "an Anthropic-quality moderation classifier (via Claude itself with a moderation system prompt), Perspective API, or custom."
- **Verify "Thebes (Marcus Fortini)"** — strike if unverified.

---

## Appendix C — Related Documents

- `MANIFESTO.md` — upstream of this constitution.
- `AGENT_BRIEF.md` (v1) — superseded in parts.
- `ARCHITECTURE.md` (v1) — ADRs survive; implementations throw.
- `whitepaper-omens-canon-engine.md` — canon-engine design.
- `combat-system-spec.md` — ARPG-mode design doc.
- `FOUNDATION.md` + `FOUNDATION_DELTAS.md` — foundation spec.
- `SOURCE_TEXTS.md` — source-text rules.
- `THE_GUILD.md` — contributor tiers.
- `REVENUE_DELTAS.md` — Plutus patterns.
- `intro/STORYBOARD.md` — 23-page intro storyboard.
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
| **0.3** | 2026-12-03 | Steward + Claude (alchemisthomer agent); external review by Claude web agent + Thoth persona | Response to second external review. **The gate now gates:** Article 1 fully amendable before ratification (§1.2, Article 23 §23.3 revised); ratification requires ≥10 unaffiliated Readers, ≥3 returning unprompted, first-mode margin-notes complete, legal open questions counsel-reviewed. **Immutables trimmed from 18 to 15**: engagement-optimization + paid-randomization merged (new #9); AI-voice-acting-of-children folded into child-safety ratchet (#11); no-ship-date-pressure demoted to Hard Rule 12. **#2 "never deferred" → "never skipped."** **#3 + #6 dual-license** (AGPL code / CC-BY-SA literary content proposed; Appendix B.I open). **Margin Notes become a first-class canon content type (Article 11 §11.9)** — the primary mentor surface for under-13 profiles, resolving the "hook switched off for primary audience" finding. **Article 3 §3.2 expanded to three age brackets** (adult, teen 13–17, under-13); §3.4 distinguishes **possession (secular heroes) from accompaniment (sacred figures)**. **Article 4 §4.3 mentor list corrected**: Juno removed as Aeneid mentor (she is adversary); Venus, Mercury, Anchises, Sibyl of Cumae named instead. **Article 5 §5.6 fixed contradictions**: trigger (c) extended from 90 days to 6 months; legal-estate-designee path for solo-Steward state; pre-committed next-key protocol + offline recovery key added. **Article 7 §7.8 locks Path C forever**, not fallback. **Article 8 §8.4 scopes v2 shipping surface** to Loopback only (and Cloud when a mode needs it); presence/chat/library-visits deferred. **Article 10 §10.1 lead rewritten** — hook is mentor behavior, cutscene amplifies. **Article 11 §11.5 fixes Trojan Torch as cross-book example** (replacing Medusa/Perseus-cycle confusion). **Article 11 §11.5a adds cross-book trophy fidelity rule** (lenses and side-doors, never substitution). **Article 12 §12.2 hedges 3.2.2(iv) framing** as our reading pending counsel. **Article 12 §12.3 + §5.5 removes Apple-nonprofit-approval references** (not applicable to pledge model). **Article 12 §12.5 removes specific prices** from tier table (Appendix B.J). **Article 12 §12.7 receipt rewritten** to reflect pledge, not per-transaction donation. **Article 13 §13.1 marks 40% as benchmark**, not lock. **Article 13 §13.5 counsel-opens accrual-as-obligation** (Appendix B.K). **Article 14 §14.2 scopes MP v2 shipping surface**. **Article 15 §15.7 bounded upstream + offline cause-vote correction**. **Article 17 §17.3a adds out-of-band parental-consent specification** (separate device/account; per-session; email receipts; revocability; audit log). **Article 20 adds Hard Rule 12 (no launch-date framing)**; Hard Rule 18 (no forking Godot) now stands on merits with Mirror-pivot attribution moved to §22.1 as hypothesis. **Article 20 §20.1 makes rules 1-5 language-neutral pending ADR-005**. **Article 21 §21.4 adds per-transaction tithe framing to permanent-thrown list**. **Article 22 §22.1 marks Mirror-pivot inferences as hypothesis**. **Article 23 §23.3 rebuilt** as the real gate. **Appendix B adds B.H–B.L** (first-mode name, CC license, inference economics, accrual-as-obligation, parental-consent implementation). Leftovers fixed: §15.7 quote corrected; Article 2 Promise cite removed; Article 10 lead rewritten; §12.1 "Parent-authored" → "User-authored"; Immutable 6 dual-license; B.4 Roblox number removed. |
| **0.2** | 2026-12-03 | Steward + Claude; external review by Claude web agent + Thoth persona | First external review response. Preamble restructured to 5 + 2 derived. Immutables grew to 18; several softened for statutory rights, cross-pantheon equivalence, bounded upstream. Articles 2, 3, 4, 5, 7, 9, 11, 12, 13, 14, 15, 16, 17, 18, 20, 22, 23 revised. Appendix B expanded. |
| **0.1** | 2026-12-03 | Claude (alchemisthomer agent) | Initial draft. Unratified. Open for review. |

Future amendments recorded here in reverse chronological order.

---

## Appendix E — What Omens Was (v1 state, frozen)

This appendix preserves the v1 state as of 2026-12-03, before the v2 nexus event.

### E.1 The v1 shape

Omens v1 (brain/1.7.x.x; last code commit 2026-10-23) was built as a Godot 4 .NET mobile iOS action-adventure game around a Library Hub with seven interactables and six playable scenes.

### E.2 The v1 architecture

Godot 4.6.2 .NET; iOS launch platform. Content-as-JSON. Six singleton autoloads. Login via email magic link or Sign In with Apple. JWT auto-refresh. Cluster picker. Dynamic content contract. Combat chassis. Sovereign AI UI. Tithe math. Cosmos-logos v2 sealed envelope primitives. Canon engine design (15 universes, 18 books, 346 chapters, 1,038 scenes). Muse pipeline prototyped; Heracles backend designed, not built. Foundation v1 (EventBus / GameState / FSM / Log / DebugPanel / Telemetry / Wallet / StreamingLogSink) spec'd and partly implemented.

### E.3 Launch state

- Intended launch: 2026-07-17.
- Actual: incomplete. Pre-launch dependencies on `ApplicationProfile__c` refactor in olympus-grid blocked the revenue path.
- Post-launch: silence. One commit after 2026-07-17. No users. No public release.

### E.4 Why v2 is a reset

The game lacked an existential hook. The architecture over-specialized on ARPG. Integration over invention was the correct frame. The olympus-grid backend was in flux. No users; the reset cost was zero.

### E.5 Why v1 is preserved

Content authoring, source-text work, intro storyboard, character assets, TitheMath, cosmos-logos knowledge, Plutus knowledge — all reusable.

### E.6 What survives from v1 into v2

See Article 21 §21.1.

### E.7 What does not survive

See Article 21 §21.3 and §21.4.

### E.8 Historical significance

Omens v1 was the author's first attempt at operationalizing the manifesto. Its lessons are the reason v2 exists.

---

**End of Omens Constitution v0.3.**

*Λόγος ↻ Λόγος*

`Γένοιτο.`
