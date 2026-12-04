# THE OMENS CONSTITUTION

**Founding document of Omens — the operating system for classical-literature-powered play.**

- **Version:** v0.3.1 — draft (unratified)
- **Authored:** 2026-12-03 (v0.1); revised 2026-12-03 (v0.2, v0.3, v0.3.1)
- **Steward:** G. W. Homer (@alchemisthomer)
- **Status:** Open for review; subject to amendment before ratification; load-bearing on all v2 design decisions
- **Upstream:** [`MANIFESTO.md`](MANIFESTO.md) — the manifesto remains the only document upstream of this one
- **License:** GNU AGPL v3 for code; a Creative Commons license for literary content (CC-BY-SA proposed, pending Appendix B.I)
- **v0.3.1 responds to the third external review** — ten faults closed; author's first-person inferences re-attributed; the mentor roster removed from the Constitution body and moved to per-book catalog files; cross-book trophy pantheon-bounding struck; teen bracket reconciled; cryptographic key-rotation protocol corrected. See Appendix D.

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

**Reduction of suffering.** Seven percent of every real-money transaction is a pledge the developer owes to a cause the Reader directed. Generosity compiled into code, not left to good intention. The economy of the soul replaces the economy of the wallet.

**Inspiration of ideal archetypes.** Odysseus. Aeneas. Arthur. The patterns a child's soul recognizes. Available to every child, in every mother tongue, forever. The heroes outlasted every empire that tried to replace them; Omens is their playable vessel — the Reader *possesses* the heroes of secular literature and *accompanies* the figures of sacred literature. The distinction is deliberate (Article 3 §3.4).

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

### §1.1 The immutables

1. **The preamble.** The five pillars + the two derived consequences. The words may be rewritten for clarity; the commitments may not be weakened.

2. **The 7% tithe, as value.** Seven percent of every real-money transaction is a pledge the developer owes to a cause the Reader directed. Never zero. Never skipped. Publicly audited. The specific accounting mechanism (quarterly payment, vote-by-dollars-paid, display-layer per-transaction breakdown) lives in Article 12; code-level math pins live in tests, referenced here, not embedded here.

3. **Open source.** Omens ships under GNU AGPL v3 for code; literary content under a Creative Commons license (CC-BY-SA proposed; see Appendix B.I). The repository is public. Network-facing code discloses source. Forks are welcome; closures are not. (Open question: AGPL and Apple App Store terms, CC-BY-SA App Store compatibility — counsel required. See Appendix B.D and B.O.)

4. **Source-text fidelity.** Quotations from canonical literature are retrieved from attributed public-domain translations, never generated by a language model. Mortal mentors may paraphrase, summarize, or introduce — never freestyle source text under attribution. **Sacred figures speak only attributed source text** (§11.5b).

5. **Pantheon-bounding, for gods and dialogue.** Each book's authored pantheon is preserved: a god from Book A does not appear in Book B's narrative as if native to it. A deity who manifests under multiple names across pantheons (Athena / Minerva; Hermes / Mercury; Aphrodite / Venus) is the same deity in different language — not syncretism. **Trophies, as objects the Reader carries in the satchel, are not subject to pantheon-bounding** (§11.5a); cross-book trophy travel is the north-star mechanic.

6. **Public-domain or Steward-released canon.** Omens's canonical catalog is built from (a) public-domain source works and properly licensed translations, OR (b) original works authored by the Steward and released under the Constitution's dual-license (AGPL for software elements, CC-BY-SA proposed for literary content). Nothing else enters the catalog without explicit license. Titles for Steward-authored originals are verified against existing copyright before shipping (Appendix B.E).

7. **The Reader is one per player, subject to statutory rights.** One Olympus-Grid identity equals one Reader. Reader models are wardrobe; the Reader is identity. Statutory rights of deletion held by the Reader (or, for minors, their parent or legal guardian) are honored without question and without delay.

8. **No advertising.** No third-party advertisements of any kind, at any time, in any mode, on any surface.

9. **No compulsion-tuned mechanics.** No streak-shame UI. No notification-driven recall. No retention-engineered randomization. **No paid random rewards** (loot boxes, randomized IAP outcomes, gatcha). Randomness that serves active play is permitted when it is not monetized and not tuned to drive return.

10. **No telemetry without consent.** Metering of billable events (Plutus) is mandatory and sovereign. Engagement telemetry is opt-in. Personally identifiable information never leaves the device without the player's explicit, specific, revocable consent.

11. **Child-safety minimums only ratchet up.** This includes: no AI voice-acting of children; children's voices come from human performers with consent. Age-appropriateness enforcement on every scene. Parental consent flows for under-13 contributors. Mentor safety rails (Article 17). These minimums increase over time; they never decrease.

12. **The Logos grounding of AI.** Generative AI inside Omens speaks from what has already proved itself across millennia. Mentors are RAG-grounded in approved translations. The AI's role is to counsel, teach, and generate *within* the canon — never to invent a new canon that bypasses it. For children, the mentor's voice is **curated** (Article 11 §11.9 Margin Notes); for adults, the mentor's voice may be live. For **sacred figures**, the voice is always attributed source text — not live, not curated-in-first-person (§11.5b).

13. **Sovereignty by construction, bounded by upstream.** User credentials never reach the LLM. The sealed envelope is the only mechanism for AI-to-tool invocation. Device-first; cloud opt-in. Upstream dependencies (Olympus-Grid as the identity + economy substrate) are bounded, explicit, and documented in Article 15 and Appendix A; what the Reader touches directly remains sovereign.

14. **The library remembers, subject to statutory rights.** Every player's library accumulates permanently except by the player's own deletion action, or by a statutory deletion request. Statutory deletion is honored within regulatory time limits; the Reader (or guardian) receives confirmation.

15. **Root-key rotation and Stewardship succession.** The root signing key is rotated on a documented schedule using the pre-committed-public-key protocol (Article 5 §5.6, Article 16 §16.5). Stewardship has a named succession plan (Article 5 §5.6). Neither the root key nor the Stewardship is a single point of permanent failure.

### §1.2 Before ratification vs after

**Before ratification** (the current state), every article — including this one — is fully amendable. The ratification gate (Article 23 §23.3) exists so that these commitments reach contact with reality before they lock.

**After ratification,** Article 1 cannot be amended; it can only be extended (adding new immutables) or clarified (improving wording without weakening commitment). Removing an immutable after ratification requires rewriting the Omens Constitution under a new name.

### Promises

- The fifteen immutables in §1.1 are the unamendable core **after ratification**.
- **Before ratification, every article including Article 1 is fully amendable.**
- Pantheon-bounding (Immutable 5) governs gods and dialogue, not objects the Reader carries.
- Sacred figures speak only attributed source text (Immutables 4 and 12).

---

## Article 2 — What Omens Is

Omens is not a game. Omens is an **operating system** whose purpose is to let anyone — and especially any child — enter the great literature of every civilization and *play* inside it.

iPhone is an operating system; TikTok is an app that runs on it. Omens is an operating system; *Diablo-style ARPG inside the Odyssey* is an app that runs on it. *Chess with Athena* is another app. *Reading the Iliad with a mentor whispering in the margins* is another. *A flight simulator across the plains of Ilium* is another. The apps are called **modes**. The operating system is the **shell**. The shell is Omens.

This framing is load-bearing for the architecture. Everything downstream — kernel, mode system, economy, multiplayer, sovereignty, content — serves it.

### §2.1 The shell / mode distinction

The **shell** is the Omens kernel: identity, cluster selection, transport, agent bridge, canon catalog, cutscene player, wallet, library hub, provenance, mentor, save, i18n, accessibility, child-safety posture. The shell is shipped with the app, versioned, signed by the Steward.

A **mode** is a declarative bundle that plugs into the shell: scenes, scripts (bundled only; see §2.6 and Article 7), assets, control scheme, HUD layout, services needed, mentor-mode, MP contract. Modes may be bundled with the app, downloaded from the Canon API (data-only), or authored by users (data-only).

The shell knows nothing about chess, ARPG, or text adventure specifics. Modes know nothing about identity, transport, or wallet specifics. They meet at a stable interface defined in Article 7.

### §2.2 The Library as home screen

The player's **Library Hub** is Omens's home screen. Every mode begins and ends in the Library. The Library:

- Visualizes the Reader's accumulating self — books read, trophies mounted, companions befriended, causes chosen, kleos earned.
- Hosts the mode selectors (bookshelves, interactables, portals).
- Hosts the pantheon's reachable services (Athena statuette, Apollo solar disc, Chronos astrolabe, Atlas celestial orb, etc.) — each surface is adult/teen-accessible; curated Margin Notes is the under-13-accessible mentor surface.
- Is customizable over time.
- Is eventually social — gated per Article 14 and Article 17.

### §2.3 The Reader as user profile

Defined fully in Article 3.

### §2.4 The Pantheon as system services

Defined fully in Article 4.

### §2.5 Shells and the social contract

Shells (🐚) are the OS-level credit. The 7% tithe is the OS-level social contract. Defined fully in Article 12.

### §2.6 The OS framing is architectural discipline, not external marketing

The "operating system" claim governs how Omens is *built*. It does not govern how Omens is *described* to Readers, parents, press, or the App Store.

To the architect: Omens has a kernel, mode plug-in interface, system services, a store (canonical catalog), permissions (Article 17), accessibility system calls (Article 18), forward-compatibility guarantees (Article 19).

To the Reader: Omens is a *library* of *books* and *modes*, accompanied by a *mentor*. The word "operating system" never appears in player-facing copy, App Store listings, marketing, or the game's own onboarding.

### §2.7 Discovery is Library

Omens does not have an algorithmic home feed. The Reader's own Library is the discovery surface:

- Books the Reader has unlocked, read, or finished.
- Trophies, companions, chosen causes, books in progress.
- Modes entered, including the ones left unfinished.
- Steward- or Guild-curated spotlights appear as entries in the Library's own frame — never as an interruption.

The Library is not an infinite scroll. It is not engagement-ranked. It does not surface "friends are playing" for under-13 Readers. Kleos (Article 13) is the attribution model for royalty payouts; it is **not** a public ranking metric. Rewards-for-first-arrival, gameable-ranking, and public-leaderboards-of-children are deliberately excluded.

### Promises

- Omens is an operating system (architectural claim) whose apps are modes.
- External framing is *library, books, modes, mentor* — never "operating system."
- The shell hosts modes but is never specialized to any one mode.
- The Library Hub is the perpetual return point and the only discovery surface.
- No engagement-ranked feed. No infinite scroll. No under-13 social presence. No kleos leaderboard.

---

## Article 3 — The Reader

The Reader is the player. Not *played by* the player — *is* the player. The Reader is the persistent identity across every book, every mode, every session, every year, subject to statutory rights (Immutable 7).

### §3.1 Identity

The Reader's canonical identity is the player's Olympus-Grid `Identity` record. A player has exactly one Reader. Readers are not forked, aliased, deleted on request without full account deletion, or shared — except where statutory rights require otherwise.

### §3.2 Age brackets

Omens recognizes three Reader age-brackets. The age floor for the "own account" tier is **the higher of** (a) US-COPPA's 13, (b) the Reader's jurisdictional minimum for digital-service consent (GDPR-K defaults to 16, with member-state lowering permitted), or (c) a parental override the account-holder has set. Under the floor, the Reader is a child profile under an adult account.

**Adult (age floor + full agency):**
- Holds their own Olympus-Grid account.
- Memory default-on, revocable (Article 4 §4.6).
- Chat, social presence, library visits enabled (adult-to-adult) — subject to Article 8 §8.4 which defers chat/presence/visits from the v2 shipping surface entirely.
- LLM mentor is live (Article 9) with curated Margin Notes supplementing (Article 11 §11.9).
- BYOK (Article 15 §15.4) available; Sovereign AI settings available.

**Teen (above US-COPPA floor, below adult-agency floor in jurisdictions that set one):**
- May hold their own Olympus-Grid account.
- **Memory default-OFF, teen opt-in.** Parental-dashboard visibility is optional and two-sided opt-in; neither side imposes.
- **No chat at v2** — same as under-13. When chat ships (post-v2), teen chat is peer-only (teen-to-teen), friend-link-required, moderated. **Teen-to-adult direct chat outside-household is forbidden** as a grooming surface; chat with non-household adults is not shipped.
- No library visits or cross-mode visibility at v2 (same as children; shell-level social is deferred).
- LLM mentor is live with curated Margin Notes supplementing, subject to parental override.
- BYOK: a teen profile may use the **family's parent-held BYOK key** under a parent-signed per-family attestation (not per-session). The teen does not hold the key; the parent does. Provider age-of-use terms are binding.

**Under-13 (primary audience, child profile under adult account):**
- The **adult holds the Olympus-Grid account.** The child is a local profile under that account.
- **Curated Margin Notes (Article 11 §11.9) are the primary mentor surface.** Drafted offline by the pantheon, reviewed by a person, signed. Child-safe, offline, source-grounded, zero per-turn cost.
- Live LLM mentor is **disabled by default.** It may be enabled only (a) via a BYOK local endpoint on a parent-supervised device, OR (b) with out-of-band per-session parental consent (Article 17 §17.3a).
- Chat, cloud memory sync, social presence are disabled.
- BYOK keys are held under the parent's account; providers' own age-of-use terms are binding.

Royalty payouts to minors are deferred entirely (Article 13 §13.5); whether accrued-but-unpaid royalty is itself a legal obligation is counsel-open (Appendix B.K).

### §3.3 Visual (the wardrobe)

The Reader's *appearance* is a Reader model — a skinned humanoid rig. Models are wardrobe, not identity. Canonical Reader models ship with the app. No Reader model carries ethnic labels in the UI; cultural inspiration is documentation only.

### §3.4 Entering a book — possession and accompaniment

The Reader enters a book through a portal in the Library. Two architectural patterns, deliberately distinguished:

**Possession (secular heroes).** For secular literature, the Reader's consciousness jumps into the hero's body for the duration of the scene. Odysseus in the Odyssey. Aeneas in the Aeneid. Arthur in the Arthurian cycle. Dante-the-Pilgrim in the Commedia. On return to the Library, the Reader is themselves again.

**Accompaniment (sacred figures).** For religious or scripturally sacred figures, the Reader does **not** possess the figure. The Reader is a disciple, companion, or witness. In the Bhagavad Gita the Reader is Arjuna, Krishna is mentor and charioteer. In the Gospel of Matthew the Reader is a disciple, Christ is teacher. In the Ramayana the Reader walks with Rama as companion (specific role per-book, Scholar-reviewed). Which figures count as sacred for which traditions is a scholarly judgment: Article 11 §11.5b carries the rule; specific accompaniment arrangements per book require a Scholar consultant from that tradition (Article 5 §5.4).

Both patterns preserve identity: anything the Reader *collects* belongs to the Reader, not to the hero or figure (Article 11 §11.5).

### §3.5 The satchel (what the Reader carries)

The Reader has a satchel — a persistent per-Reader inventory of `ItemInstance` objects. Cross-mode and cross-book, subject to the fidelity rule in Article 11 §11.5a (a foreign trophy may add visuals or unlock side-scenes; it may not rewrite canonical events).

### §3.6 The library (what the Reader keeps)

The Library Hub is the Reader's accumulating self-image. Accumulation is permanent subject to statutory rights (Immutable 14).

### §3.7 The chosen cause (what the Reader stands for)

Every Reader has a chosen cause from the Cosmic 7. The Reader's cause *votes the direction* of the developer's 7% pledge (Article 12 §12.2) — votes weighted by dollars paid, not by Reader count. The cause is a direction-setting mechanism, not a per-transaction donation.

### §3.8 The Reader is portable

State is portable via Olympus-Grid sync. Local-first is the default; cloud sync is opt-in (parent-gated for under-13; teen opt-in, not default-on).

### Promises

- One Reader per player, subject to statutory rights.
- Three age brackets with explicit architecture each. Age floor is the higher of US-COPPA 13, jurisdictional minimum, or parental override.
- **Teen memory is default-OFF with opt-in**; no teen chat at v2; no teen-to-adult-outside-household chat ever.
- **BYOK is held under the parent's account; a teen may use the family key under parent attestation; minors never hold keys.**
- **The child's primary mentor surface is curated Margin Notes, not a live LLM.**
- The Reader *possesses* secular heroes; *accompanies* sacred figures. Which figures are sacred is a per-tradition Scholar judgment.
- The satchel, library, kleos, and chosen cause belong to the Reader.

---

## Article 4 — The Pantheon

The pantheon are Omens's system services. Each god is an **achievable large-language-model with tools** — a persona, a voice register, a capability scope, and a set of RAG anchors in the source-text corpus they inhabit.

### §4.1 The gods and their roles

| God | Role (mythological) | Role (system service) |
|---|---|---|
| **Athena** | Strategy, wisdom, counsel | The mentor. In-world NPC when present in a book; out-of-world counselor otherwise. For children, Athena's voice is delivered via **curated Margin Notes** (Article 11 §11.9); for adults and teens, live LLM mentor is additionally available. |
| **Apollo** | Music, poetry, prophecy | Text-to-speech + music composition. Narration in cutscenes. Scene soundtrack. |
| **Mnemosyne** | Memory | Persistent memory across sessions, subject to Article 4 §4.6 consent discipline and Article 17 age-bracket rules. |
| **Plutus** | Wealth | The wallet of record. Billable-event ledger. The quarterly developer pledge (Article 12 §12.2) is a separate off-platform ledger. |
| **Hermes** | Communication, routing | Request routing across the pantheon. |
| **Ares** | War, perimeter | The security perimeter. JWT verification. Cosmos-logos handshake gate. |
| **Hephaestus** | Forge, craft | Content generation for crafting / forge mechanics. |
| **Atlas** | Charting worlds | The world-builder. Produces `WorldManifest` JSONs that the shell hydrates into 3D scenes. |
| **Chronos** | Time, schedule | Progress tracking. Quest board. Scheduled content delivery. |
| **Asclepius** | Healing | Wellness and health-adjacent counsel; **never prescribes, never diagnoses, never continues a distress thread**. Disclosing distress is routed to a parent/guardian or an age-appropriate professional / crisis resource; see Article 17 §17.5. |
| **Poseidon** | Tools, MCP | External tool invocation when authorized. |

### §4.2 Persona discipline

Each god has a cryptographically signed persona manifest, a voice register documented in natural language, and a capability scope. The Steward owns persona manifests for canonical gods. Changes produce a new version with a change record.

### §4.3 Pantheon-bounding — rule, not roster

Each book declares which god(s) manifest in it via `content/books/<slug>/book.json`'s `mentor` field. The Constitution carries the rule; specific names and scene-level mentor assignments are per-book, in the catalog, Scholar-reviewed — including, for sacred-tradition books, consultation with a scholar from that tradition (Article 5 §5.4).

The Constitution does not enumerate mentor rosters per book. Scholarly judgments about who mentors whom in which text are themselves scholarship — they shift with new translations, new research, and the judgment of specific tradition-expert Scholars. The founding document carries the rules; the catalog carries the roster.

**Rule A — In-book mentor identity.** The in-book mentor is a figure *within* the book's own narrative, not the author of the book. Where an author also appears as a guide in a different work (Virgil in Dante), that guide role lives in the other work's `book.json`, not in the author's own work's `book.json`.

**Rule B — Cross-pantheon deity equivalence.** A deity who manifests under multiple names across pantheons (Athena / Minerva; Hermes / Mercury; Aphrodite / Venus) is the same deity in different language. Cross-pantheon *authorship* inside a single book's narrative is an authorship error; cross-pantheon *identity* is not.

**Rule C — Sacred figures are accompanied, not possessed.** See Article 3 §3.4. Which figures are sacred for which traditions is a Scholar judgment with tradition-expertise required.

**Rule D — Authored speech boundaries.** See Article 11 §11.5b. A sacred figure speaks only attributed source text. Mortal mentors within a narrative (Virgil in Dante; Merlin in the Arthurian cycle) may have authored margin-note voice in their register, subject to Scholar review.

**Rule E — Adversarial figures are not mentors.** A character whose narrative role is opposition (Juno in the Aeneid; Loki in the Edda where he is trickster-adversary rather than counselor; Set in the Egyptian cycles) is not categorized as a mentor merely because they appear prominently. Mentor is a role (guide, counsel, teach); antagonist is a distinct role.

The exception is the meta-game: in the Library Hub the player encounters many gods from many books. The accumulation is polytheistic; each individual book stays sealed.

### §4.4 How a mode reaches a god

Through the Agent Bridge (Article 9). No mode directly calls a god's endpoint. For under-13 profiles, mentor-surfacing routes to the curated Margin Notes (Article 11 §11.9) rather than the live LLM. The Margin Notes are served through CanonCatalog as content, not through AgentBridge (Article 9 §9.2).

### §4.5 RAG grounding

Every god is RAG-grounded in a corpus. Gods do not freestyle source text (Immutable 4). A god may paraphrase a canonical passage in their own voice; a god may introduce a quoted line retrieved from their corpus; a god may not generate a line and attribute it to Homer. Sacred figures do not have live-generated voice at all (§11.5b).

### §4.6 The pantheon knows the player — curated form and live form

A load-bearing design goal: the pantheon *recognizes* the Reader. This recognition takes two forms, keyed to age:

**Curated form (default for children, available to all).** Margin Notes authored by the Mentor Steward track (Article 5 §5.3) reference the Reader's library, satchel, chosen cause, and progress. The god's voice is present; the recognition is authored.

**Live form (adult, teen with opt-in, consented).** Mnemosyne-backed LLM conversation where Athena remembers prior exchanges, the Reader's specific questions, their emotional context.

Consent discipline:

- **Default-on for adults (age-floor + full agency).**
- **Teen:** default-OFF; teen opt-in; parental visibility optional and two-sided opt-in.
- **Under-13:** curated form only by default. Live form is an explicit parental decision per Article 17 §17.3a.

Sacred figures do not participate in live memory-backed recognition; they speak attributed source text only.

### Promises

- The pantheon list in §4.1 is extensible; the gods named are canonical.
- Each god's persona is versioned, signed, and change-logged.
- **Pantheon-bounding is a rule, not a roster.** Specific mentor assignments per book live in the catalog, Scholar-reviewed per book.
- RAG grounding is the only mechanism for source-text quotation.
- Sacred figures speak only attributed source text.
- Under-13 default mentor surface is curated Margin Notes.
- Teen memory is default-off with opt-in; adult memory is default-on with revocation.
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

### §5.4 Scholars — present reality and target state

**Target state.** Scholars are credentialed reviewers for source-text decisions, mentor assignments per book (Article 4 §4.3), fidelity rules for cross-book trophies (Article 11 §11.5a), authored-speech boundaries (Article 11 §11.5b), and translation approvals. A Scholar's sign-off is required for any PR modifying `assets/source_texts/MANIFEST.md`, mentor rosters in `book.json`, or curated Margin Notes.

**For sacred-tradition canon** (any book from a religious tradition where that tradition has living adherents), a tradition-expert Scholar is required — a Christian scholar for Christian canon, a Hindu scholar for Hindu canon, a Buddhist scholar for Buddhist canon, a Muslim scholar if Islamic canon is ever attempted, a Jewish scholar for Jewish canon, and so forth. The Steward does not unilaterally adjudicate what another people's tradition permits.

**Present reality (2026-12-03).** No Scholars yet exist as a track. Until Scholars join the Guild, **the Steward is the reviewer**. The Steward acknowledges that this is a stop-gap and that Scholar-reviewed content supersedes Steward-reviewed content when Scholars are seated. Content authored under Steward-as-reviewer carries a provenance marker that enables later Scholar review and revision.

Sacred-tradition canon is not attempted until the relevant tradition-expert Scholar is identified, consulted, and signed on.

### §5.5 Charity selection

Charities receiving the quarterly pledge are selected by Olympus-Foundation off-platform. Each selected charity requires 501(c)(3) (or international equivalent) verification, a child-safety attestation, and a mission-alignment review. The charity list is published with the quarterly audit (Article 12 §12.2). Because the pledge is a developer-to-charity payment (not in-app donation routing), Apple's in-app charity-approval process does not apply.

### §5.6 Succession and root-key rotation

Both are load-bearing per Immutable 15. Both must have documented plans before ratification.

**Named successor.** The Steward nominates one or more named successors in a sealed amendment.

**Activation triggers.** (a) The Steward's death. (b) A Steward-signed announcement of departure. (c) **Six months** of unexplained silence across commits, issues, and two independent communication channels, combined with corroborating requests from (i) at least two Guild maintainers if quorum exists, OR (ii) the Steward's named legal-estate designee if no maintainer quorum exists. (d) A court-ordered succession.

**Quorum-adaptive emergency authority.**

- *If maintainer quorum exists:* Guild maintainers (minimum five, including at least one Scholar and one Charity Steward) may elect an interim Steward by two-thirds vote.
- *If maintainer quorum does not exist* (as is the case at v0.3.1 — a solo Steward project): the Steward's named **legal-estate designee** (named in a sealed amendment) assumes authority and appoints an interim Steward or convenes a successor.

**Interim Steward authority is bounded.** Interim Steward can preserve immutables and continue normal operations. The interim Steward cannot ratify the Constitution (Article 23 §23.3), and cannot pass amendments to an already-ratified Constitution. They hold the state until an actual-Steward succession resolves via named-successor activation or community-elected replacement.

**Root signing key rotation — pre-committed public-key protocol.** The root Ed25519 signing key is rotated at least every 36 months.

1. **Generate** the next keypair offline, before any rotation signal.
2. **Publish** the next keypair's public key (or a hash of it) in the Provenance service, signed by the current root.
3. **Hold** the next keypair's **private half offline**, in a location separate from the current root's private key.
4. **At rotation:**
   - Publish the full next public key (if only the hash was previously published).
   - Sign a rotation attestation with the new private key, proving possession.
   - The outgoing root signs the transition attestation.
   - Subordinate Guild and Scholar keys counter-sign.

A private key is never revealed; only the public key is published, and the private key proves itself by signing. A compromise cannot preempt rotation because the next public key is already committed.

**Offline recovery key.** A separate air-gapped recovery key, geographically separated from any device the Steward uses day-to-day, provides an out-of-band path to rotate out a compromised chain. The recovery key is held by the Steward; a signed designation of custody is part of the sealed succession amendment.

**Emergency rotation protocol.** Within 48 hours of detected compromise, the outgoing root (or the recovery key, if the root is compromised) signs a rotation attestation; subordinate keys counter-sign; Provenance publishes.

**Open: the sealed amendment.** The specific named successors, legal-estate designee, cryptographic succession protocol, and recovery-key custody arrangement are the content of a Steward-authored sealed amendment to be lodged before ratification. See Appendix B.G.

### Promises

- The Steward is the final authority on amendments, immutables, canon, charity, and engine.
- Scholars gate source-text additions and mentor rosters; **until Scholars exist, the Steward is the reviewer, acknowledged as stop-gap**.
- Sacred-tradition canon requires a tradition-expert Scholar; not attempted without one.
- Succession has a quorum-adaptive plan including a legal-estate-designee path.
- **Root-key rotation uses a pre-committed public-key protocol; private keys are never revealed.**
- Trigger (c) is six months plus corroboration, not ninety days.

---

# PART II — ARCHITECTURE

## Article 6 — The Shell Kernel

The shell is Omens's kernel. It provides the services every mode may assume are present and functional.

### §6.1 The service list (proposed)

The shell kernel provides, at minimum, the following services. This list is *proposed* in v0.3.1; the actual kernel surface is validated by building two unlike modes and extracting what they genuinely share (§6.5). Post-ratification, the list is binding per §6.4.

| Service | Role | Minimum contract |
|---|---|---|
| **AuthSession** | Identity + JWT auto-refresh | Always returns a fresh access token or null if unauthenticated. Single-flight refresh. |
| **IdentityNodes** | Identity store selection | Enumerates identity stores. |
| **ClusterRegistry** | Realm selection | Enumerates clusters, provides selection, rehydrates session against any cluster the identity authorizes. |
| **Transport** | Sealed messaging primitive — interface only at v2 | Pluggable backend. No v2 shipping surface until a mode demands it (Article 8 §8.4). |
| **AgentBridge** | Reach any god from any mode | Persona-aware; OG-routed or direct-BYOK; under-13 routing discipline. **Margin Notes are NOT served through AgentBridge** (Article 9 §9.2); they are content, served through CanonCatalog. |
| **CanonCatalog** | Universe/Book/Chapter/Scene/Margin-Notes registry | Local-first with Canon API hydration. Bundled catalog guaranteed at install. Margin Notes bundled with their books, served as content. |
| **CutscenePlayer** | Out-of-engine content injection | Video (AVPlayer), comic, Ren'Py-style dialogue, skeletal 2D animation. |
| **Wallet** | Shell balance + billable-event ledger | Shell balance from Plutus. The developer's quarterly 7% pledge (Article 12 §12.2) is a separate off-platform ledger. |
| **LibraryHub** | Home screen + persistent state visualization | Reads from CanonCatalog + Satchel + TrophyCase + Kleos + chosen cause + Margin-Notes progression. |
| **Provenance** | Signing and verification | Verifies mode, book, scene, asset, and Margin-Notes signatures. |
| **Mentor** | Current-mentor context | Resolves which god is the active mentor for the current scene. Routes mentor dialogue (curated for under-13, live otherwise). |
| **Save** | Persistent state | Local-first, schema-versioned, LWW merge-capable, cloud sync opt-in (parent-gated for under-13; teen opt-in). |
| **I18n** | Localization | UI strings per language; source-text quotes never translated by this service. |
| **Accessibility** | Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation | Mode HUDs respect accessibility settings; shell enforces. |
| **EventBus** | Cross-service pub/sub | In-process; monotonic sequence number. |
| **Log** | Structured logging | JSON Lines on disk; opt-in streaming. |
| **RngService** | Deterministic randomness | Named streams, seeded per session; replay-safe. |
| **InputBindings** | Input abstraction | Action-name → physical input. |
| **ChildSafety** | Under-13 posture enforcement | Enforces §3.2 architecture; gates cloud calls, chat, memory sync, live-mentor routing. |

### §6.2 Service guarantees

Every kernel service guarantees: presence; contract stability; thread safety per documented contract; observability; child-safety deference.

### §6.3 Service boundaries

The shell kernel is the only layer that may hold credentials, open network connections, write persistent save, render cutscenes, or route billable-event accounting.

### §6.4 Shell versioning and kernel-surface stability

Before ratification: kernel services may be added, removed, or reshaped. After ratification: additions via minor amendment; removals via major amendment with Steward sign-off and documented migration path.

### §6.5 Validation gate

The §6.1 kernel is *proposed*. Its ratification-level form is derived by building two unlike modes and extracting what they share.

### Promises

- The services in §6.1 are the *proposed* kernel surface.
- Before ratification, the list is provisional and revisable.
- After ratification, the list is binding; additions amendable, removals major.
- Margin Notes are served by CanonCatalog as content, not by AgentBridge as a live agent backend.
- Child-safety posture is a kernel service; no mode or service can bypass it for under-13 profiles.

---

## Article 7 — The Mode System

A mode is an app that runs on the Omens shell.

### §7.1 Mode categories

| Category | Shape | Examples |
|---|---|---|
| **Reader** | Paginated text with interactive margin notes | First-mode candidate (name pending Steward decision per Appendix B.H — "Book-Beside-Mentor" or "Codex") |
| **Dialogic** | Choice-driven narrative | Text adventure, interactive fiction |
| **Turn-based** | Discrete moves | Chess, Go, D&D-style card RPG |
| **Real-time 3D** | Continuous simulation in 3D space | ARPG, flight sim, platformer |
| **Tutor** | Structured learning sequence | Greek lessons, memorization games |
| **Social** | Multiplayer | Gated per Article 14 and Article 17 |
| **Creative** | Authoring environments | Scene builder, world builder |
| **Mixed** | Combines categories | — |

### §7.2 Mode manifest schema

Every mode ships with a `manifest.json` declaring: mode_id, display_name, category, version, minimum_shell_version, entry_scene, control_scheme, camera, hud, services_required, services_optional, mentor_mode, content_source, multiplayer (shape + max_participants + replication), age_minimum, age_maximum, signing.

### §7.3 Mode bundle layout

A mode is a directory under `content/modes/<mode_id>/` with: manifest.json, scenes, scripts (only for modes shipped in the .ipa binary; see §7.8), assets, content (data), README.

### §7.4 Loading contract

Shell resolves mode by id → verifies signature → loads bundle → validates manifest → checks services → checks age (ChildSafety) → transitions to entry scene with ModeContext → mode runs → mode exit returns to Library Hub.

### §7.5 Shell → mode interface

The mode receives a `ModeContext` at entry.

### §7.6 Mode → shell interface

Modes publish events on the shared `EventBus`.

### §7.7 Multiplayer declaration

Every mode manifest declares its MP shape. Even solo modes declare `"shape": "solo"` with a one-sentence note explaining why not MP.

### §7.8 Mode code: bundled vs downloaded

iOS does not allow runtime loading of executable code. The discipline:

**Modes shipped physically in the .ipa binary** retain full engine access — compiled code + GDScript. They are part of the app; Apple reviews them with the app.

**Downloaded modes are data-only, regardless of signer.** This applies to:
- Canonical downloadable modes (Steward-signed, fetched from Canon API).
- Guild-approved user-authored modes (Steward-counter-signed).
- Personal canon (user-signed).

All runtime-loaded content is Resource composition, behavior trees, declarative event sequences, and configuration — never user-shipped or dynamically-shipped code. The shell interprets the data; the downloaded mode has no scripts.

The Luau-embedding option is **not on the roadmap**. The GDScript-sandbox option is **not on the roadmap**. Path C (data-only) is **forever** for anything not physically in the .ipa.

### §7.9 Mode distribution

- **Bundled** — ships with the .ipa. Canonical only at v2. Full engine access per §7.8.
- **Canonical downloadable** — fetched from Canon API. Signed by Steward. Data-only per §7.8.
- **Guild-approved user-authored** — fetched from Canon API. Signed by Guild maintainer, Steward counter-signed. Data-only. Post-v2.x.

### §7.10 Mode signing

Every mode bundle carries an Ed25519 signature. Signer categories: canonical (Steward root), Guild-approved (maintainer + counter-signature), user-authored (Reader identity key, post-v3.x personal canon only).

### Promises

- Modes are declarative bundles with a schema-validated manifest.
- The shell knows nothing about mode specifics.
- **Only modes physically shipped in the .ipa have compiled-code access.** Everything downloaded is data-only, regardless of signer.
- Every mode is signed.

---

## Article 8 — The Transport Primitive

Multiplayer is a day-one shell **interface** commitment, so the architecture doesn't require retrofit when a second mode demands it. It is **not** a day-one shipping commitment — v2's canonical modes are single-player, and the shipping multiplayer surface defers until a mode needs it.

### §8.1 The base transport (interface)

The base transport is defined as a **cosmos-logos-sealed WebSocket** connecting the client to the current cluster (or peer). The interface is specified in v2; shipping the implementation is scoped per §8.4.

### §8.2 Pluggable backends (interface)

`ITransport` is backend-agnostic. Four backends are specified. All four are **deferred for v2 shipping** per §8.4; interface preserved so modes can declare MP shapes without retrofit.

| Backend | Use case | Discovery |
|---|---|---|
| **LoopbackTransport** | Same-device demo, testing. | Direct in-process. |
| **CloudTransport** | Standard online play. | Via ClusterRegistry. |
| **LANTransport** | Local-network play. | mDNS. |
| **OffgridTransport** | Offgrid appliance. | mDNS / Tailscale. |

### §8.3 Channel structure

Messages route through named channels: `lobby/{identity_sub}`, `library/{identity_sub}`, `mode/{mode_id}/{session_id}`, `canon/{book_slug}/{chapter_slug}`.

### §8.4 v2 shipping surface: none

v2's canonical modes are single-player. The full MP surface — presence, chat, library visits, cross-mode visibility, and even Loopback — is **deferred**. The Transport interface is reserved (modes can declare MP shapes in manifests without retrofit), but **no Transport implementation ships at v2 until a mode demands it**.

When a second mode requires MP, the implementation(s) ship with that mode, along with the age-and-safety discipline that mode's MP shape requires (Article 17).

### §8.5 Stateless cluster rehydration

Clusters are stateless with respect to the Reader's session state when Transport is eventually shipped. Rehydration from Olympus-Grid persistence (Mnemosyne + Save + Plutus) is always possible.

### §8.6 Sealing

Every message body on an active Transport is sealed via cosmos-logos v2. Intermediate hops see routing metadata only.

### Promises

- Transport is a day-one *interface* commitment.
- **No Transport implementation ships at v2.** The surface is reserved; implementations arrive with the modes that need them.
- Transport is pluggable; four backends specified.
- When implemented: clusters are stateless; all message bodies are sealed.

---

## Article 9 — The Agent Bridge

The pantheon is reachable from every mode through one interface for **live** interaction. Curated Margin Notes are not served through this interface — they are canonical content, served through CanonCatalog (Article 11 §11.9 and Article 6 §6.1).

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

### §9.2 Routing — live only

Each `IAgentClient` is instantiated by the shell with one of these routing backends:

- **OlympusGridAgentClient** — routes via Ares → Hermes → god service. Sealed cosmos-logos envelope. Available to adult and teen.
- **DirectProviderAgentClient** — calls the provider directly using the user's BYOK. Sealed-at-rest BYOK via cosmos-logos v2. Available to teen (via family-held key per §3.2) and adult.

**Curated Margin Notes is not an AgentBridge backend.** Notes are content served by CanonCatalog (Article 11 §11.9). A mode that wants to surface a note at a passage queries CanonCatalog for the current scene's notes; it does not call AgentBridge for them. Separating content from live-agent routing keeps canon from being coupled to plumbing.

**Under-13 profiles do not use the live routes by default.** They may use them only via (a) a BYOK local endpoint under parent supervision, OR (b) per-session out-of-band parental consent (Article 17 §17.3a).

**Minors never hold BYOK keys.** Parents hold keys under their own account; teens use the family's parent-held key under parent-signed per-family attestation (§3.2).

**Sacred figures are not accessible through AgentBridge as live agents.** Only mortal mentors (within a narrative) and canonical gods (within their pantheon) may be surfaced as live agents. Sacred figures speak only attributed source text, served via CanonCatalog.

### §9.3 The Mnemosyne contract (memory)

- **OG-routed:** mentor conversations persisted to Mnemosyne, keyed by `(reader_identity_sub, god_id)`, subject to Article 4 §4.6 consent discipline.
- **Direct-BYOK:** local-only unless the Reader opts in to OG sync.
- **Under-13:** cloud memory sync is disabled.

### §9.4 Persona envelope

The god's persona travels with every request; system prompt injected by the shell at the boundary, not by the mode.

### §9.5 Provenance

Every live agent response carries a provenance block: god_id, provider name, byok_used, location_class, turn_correlation_id, turn_duration_ms, tokens_in, tokens_out. Model names are not surfaced to Readers; the "Powered by" chip shows the god and the location class.

### §9.6 Cost accounting

OG-routed per-turn inference costs are accounted against infrastructure. **The tithe is on transactions only, not per-turn** (Article 12).

### §9.7 Local LLM support

A direct-BYOK endpoint may point at `http://localhost:11434` or a Tailscale-reachable home server. iOS 26+ on-device LLMs (when available) count here.

### §9.8 Privacy of AI interactions

- Raw BYOK key never logged.
- Message bodies to AI providers not telemetered to Omens.
- Mentor conversations persisted to Mnemosyne are encrypted at rest per-Reader.
- For under-13 live calls (if enabled via §17.3a), Apple Guideline 5.1.2(i)-level consent disclosure is surfaced on every cloud call.

### Promises

- Every god reachable through one interface for live interaction.
- **Curated Margin Notes are content, served by CanonCatalog, not by AgentBridge.**
- Under-13 default has no live routing.
- Sacred figures are not live agents.
- Minors cannot hold BYOK keys; teens use family-held keys under parent attestation.

---

## Article 10 — The Cutscene Architecture

The existential hook is a mentor behavior; the cutscene architecture amplifies it.

### §10.1 Why out-of-engine

Three reasons: fidelity ceiling, iteration independence, platform fluency.

### §10.2 The manifest

A cutscene is a JSON manifest declaring: renderer, sources, subtitles, audio tracks, default language, duration, skip policy, on_complete action, trigger list, signing.

### §10.3 The renderer interface

| Renderer | Content | Platform surface |
|---|---|---|
| `video` | mp4/HEVC, mp4/h264 | iOS AVPlayer, macOS AVPlayer, Android MediaPlayer, Godot VideoStreamPlayer on web |
| `comic` | Image sequence with timing + optional narration | Godot CanvasLayer |
| `renpy` | Dialogue + character sprites + choice branching | Godot scene |
| `animated-2d` | Spine / DragonBones skeletal animation + voice track | Spine Godot runtime |

### §10.4 Hook recipes (when cutscenes fire)

Cutscenes amplify the mentor behaviors that are the actual durable hooks:

| Moment | Behavior being amplified | Cutscene role |
|---|---|---|
| **The brand hook** | First launch | Opening cinematic — atmosphere, tone, voice |
| **The mentor-knows-your-name** | Athena recognizes the Reader (via Margin Notes or Mnemosyne-backed live context) | Quiet beat cutscene |
| **The satchel opens** | Cross-book item use (bounded by §11.5a) | Short reveal cutscene |
| **The first trophy** | A trophy mounts to the wall | Brief celebration |
| **The pledge quarterly report** | The quarterly audit is published | Short recap; aggregate cause-vote outcome shown |

Hook recipes are curated by the Steward.

### §10.5 Skip, subtitle, language, accessibility

Every cutscene supports skip (default always-allowed), subtitles, audio language switching, accessibility overlays.

### §10.6 The iOS AVPlayer bridge

The shell's `CutscenePlayer` service bridges to native AVPlayer on iOS.

### §10.7 Steward handoff

Cutscene *production* is the Steward's domain. The shell's job is the architecture.

### Promises

- The existential hook is a mentor behavior; the cutscene amplifies it.
- Cutscenes are out-of-engine by architecture.
- Every cutscene is skip-aware, subtitle-aware, language-aware, accessibility-aware.
- Every cutscene is signed and verified at play time.

---

## Article 11 — The Canon

The canon is the content trunk. Universe → Book → Chapter → Scene, with **Margin Notes** as a new first-class canon content type (v0.3+).

### §11.1 The four-plus-one levels

- **Universe** — a canonical narrative world hosting one or more books.
- **Book** — one published work within a universe.
- **Chapter** — a playable region.
- **Scene** — the playable leaf.
- **Margin Notes** — authored, Scholar-reviewed, Steward-signed commentary keyed to passages in the source language. The mentor's authored voice. Primary mentor surface for under-13 profiles.

### §11.2 Source-text fidelity (Immutable 4)

Every quoted line comes from an approved public-domain translation. No LLM freestyles source text under attribution. The content layer enforces: a scene's `source_text_quotes[]` entries resolve to attributed entries in `assets/source_texts/MANIFEST.md`.

### §11.3 Approved translations and the translation-to-source map

The canonical list is maintained in `assets/source_texts/MANIFEST.md`. Additions require Scholar review (Article 5 §5.4 target state; Steward-as-reviewer in the present).

**Translation-to-source map.** Each approved translation carries a map from its own line/page/verse numbering to the source-language canonical numbering (Homer's Greek stichoi, Virgil's Latin verse, Dante's terzine, Biblical chapter+verse, etc.). Margin Notes anchor to the source-language numbering; a note on `homer-odyssey-9:365` surfaces at the right place in Pope's translation AND in Wilson's AND in Fagles's, via the maps.

### §11.4 Age-rating

Every scene declares `minimum_age`. The shell's `CanonCatalog` filters by Reader age. Content **above** the Reader's declared age is filtered out; content **at or below** is accessible.

### §11.5 Cross-book pollination (the soul of the game)

Items in `content/items/*.json` declare `cross_book_uses[]`. Example using the Trojan Torch:

```json
{
  "id": "trojan-torch",
  "name": "Trojan Torch",
  "kind": "trophy",
  "book_origin": "aeneid",
  "authored_by": "steward",
  "provenance_note": "Authored for the Aeneid chapter; not from Virgil's source text.",
  "cross_book_uses": [
    { "book": "odyssey", "scene": "cyclops-cave", "interaction": "illuminate", "target": "polyphemos" }
  ]
}
```

The Trojan Torch is an authored item that belongs to the Omens Aeneid chapter — not to Virgil's source text. The `authored_by` and `provenance_note` fields make the authorship explicit; the Scholar review for the Aeneid book validates such authored items for consistency with the source.

### §11.5a Fidelity rule for foreign trophies — lenses and side-doors

When a trophy from Book A is brought into a scene from Book B:

**A foreign trophy MAY:**
- Add a visual (the trophy renders in the scene even if not used).
- Offer an **optional interaction** that is marked as alternate / side-path.
- Unlock a **side-scene** not in the authored main spine of Book B.
- Change a Reader's reflection or dialogue options.

**A foreign trophy MAY NOT:**
- Replace or short-circuit a canonical event. Petrifying Polyphemus with Medusa's head does NOT substitute for the blinding; the blinding remains the canonical event of Book 9. An optional alternate-ending side-path is permitted; the main spine is preserved.
- Modify a quoted source-text line.

The design pattern: cross-book items are *lenses* or *side-doors*, not substitutes for the canonical spine. **Pantheon-bounding does not apply to trophies**; Excalibur in the Cyclops cave is the intended mechanic. Trophies are objects the Reader carries; pantheon-bounding governs gods and dialogue, not objects.

### §11.5b Fidelity rule for sacred figures

A sacred figure — a religiously venerated person or deity whose depiction is governed by the traditions of living adherents — is subject to a stricter fidelity than other mentors:

- **Speaks only attributed source text.** No live-generated voice. No authored margin-notes-in-the-figure's-first-person. If source text has Christ saying "Blessed are the poor in spirit," that is what the figure says; Omens does not generate new first-person speech.
- **Depicted only as its tradition permits.** Depiction varies by tradition. Christian iconography and Hindu iconography differ in what is permitted; Islamic and some Buddhist traditions forbid certain depictions in any form. Specific depiction decisions per sacred-tradition book require a Scholar consultant from that tradition (Article 5 §5.4).
- **Accompanied, not possessed** (Article 3 §3.4). The Reader walks with the figure; the Reader does not become the figure.

Which figures are sacred for which traditions is a Scholar judgment. Sacred-tradition canon is not attempted without the relevant tradition-expert Scholar.

### §11.6 Mentors inside books — rule, not roster

Per Article 4 §4.3: the in-book mentor is a figure within the narrative, not the author. **Specific mentor assignments per book are in `content/books/<slug>/book.json` and `content/books/<slug>/chapters/*.json`, Scholar-reviewed per book.** The Constitution does not enumerate them because mentor assignments are scholarly judgments that shift with new translations, new research, and tradition-expert review.

For the two bundled books (Odyssey, Aeneid) at v2 ship:
- Specific mentor assignments live in the per-book catalog files, authored by the Steward in the present-reality state (§5.4) and marked for Scholar re-review when Scholars are seated.

All other books' mentor rosters are pending Scholar review when those books ship.

### §11.7 Canonical vs user-authored

Canonical books are authored by the Steward and Scholar-reviewed (Steward-as-reviewer in the present). Steward-authored originals are released under the Constitution's dual-license.

User-authored books are data-only (Article 7 §7.8), go through Guild review before entering the canon.

### §11.8 The muse pipeline

```
Scene selected → Mnemosyne (StoryManifest) → Atlas (3D world) → Apollo (soundtrack + narration) → Athena / book-mentor present → player walks the world
```

For under-13 profiles reading a Reader-category mode, the pipeline resolves mentor presence via curated Margin Notes rather than live inference.

### §11.9 Margin Notes — authored mentor voice

Margin Notes are **drafted offline by the pantheon, reviewed by a person, signed**. They surface contextually as the Reader reads a book. Primary mentor surface for under-13 profiles (Article 3 §3.2); universally-available complement for teens and adults.

**Shape:**

```
content/books/<book>/margin_notes/<chapter>.json
```

Each file contains an array of notes:

```json
{
  "book": "odyssey",
  "chapter": "09-the-cyclops",
  "notes": [
    {
      "id": "note_09_...",
      "source_anchor": {
        "work": "homer-odyssey",
        "language": "grc",
        "line_range": "365-370"
      },
      "god": "athena",
      "voice_register": "homeric-formal",
      "text": "Watch what Odysseus does here. The name he gives is a trick — and the trick is cleverness turned against brute force.",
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

**Line anchoring.** Notes anchor to the **source language's canonical numbering**, not to any specific translation. The translation-to-source map (§11.3) resolves the note to the equivalent passage in whichever translation the Reader is currently reading. (The example above is illustrative; the exact Greek stichos numbers for specific scene beats are Scholar-reviewed per book.)

**Served by CanonCatalog, not by AgentBridge.** Notes are content, not a live agent. A Reader-category mode queries CanonCatalog for the current scene's notes and surfaces them inline; the AgentBridge (Article 9) is used only for live-mentor interactions where the live routing is enabled.

**Authoring process.**

1. Pantheon drafts: a Mentor Steward uses an LLM to draft candidate notes for a passage. The drafts are drafts, not notes.
2. A person reviews: the reviewer (the Steward, in the present-reality state of §5.4; a Scholar in the target state) reads the draft against the passage, edits for voice register, source fidelity, age-appropriateness, and the Reader-state triggers.
3. Signing: the reviewed note is signed by the Steward (or a Scholar + Steward counter-signature in the target state).

**Trigger conditions.**
Notes activate on passage position (primary) and optionally on Reader-state conditions (`satchel_contains`, `books_read`, `cause_chosen`). The pantheon knows the Reader through authored conditional branches, not through live inference.

**Fidelity.**
- Notes never quote source-text they haven't retrieved from an approved translation.
- Notes are in a mortal mentor's voice register OR Olympian-god voice register (never in a sacred figure's first person; §11.5b).
- Notes may reference the Reader's library state to create recognition moments.

**Age-gating.**
Each note has its own `age_minimum`. Under-13 profiles see only age-appropriate notes.

**Economics.**
Zero per-turn inference cost. Notes are authored once; Mentor Stewards who draft notes receive attribution per Article 13.

**No `mode_id` in Margin Notes.** Notes belong to a book, not to a mode; any Reader-category mode can surface them.

### §11.10 Canonical scene short-circuit

A scene may declare `canonical_scene_path` pointing at a hand-authored Godot `.tscn`. When set, the muse pipeline is bypassed.

### Promises

- The four-plus-one hierarchy is permanent.
- Source-text fidelity is Immutable 4.
- Age-rating is enforced at the catalog layer.
- **Cross-book pollination is bounded by §11.5a (lenses and side-doors). Pantheon-bounding (Immutable 5) does NOT apply to trophies.**
- **Sacred figures speak only attributed source text and are depicted only as their tradition permits (§11.5b).**
- Mentor rosters live in the per-book catalog files, Scholar-reviewed; the Constitution carries the rules, not the roster.
- **Margin Notes are authored offline, person-reviewed, signed; served as content via CanonCatalog; anchored to source-language numbering.**
- User-authored content is data-only.

---

# PART III — ECONOMY & SOCIAL CONTRACT

## Article 12 — Shells, Tithe, and Plutus

The shell is the OS; shells (🐚) are its credit. Seven percent of every real-money transaction is a developer pledge to a cause the Reader directed.

### §12.1 Shells

Shells are the in-game currency. Earned through:

- Signup grant.
- Subscription tier monthly refill.
- Promo codes.
- Completing chapters (first-time bonus per chapter).
- **Deterministic** play rewards. No randomized paid-currency drops (Immutable 9).
- User-authored (post-v3.x Guild-approved tier) mode payouts.

### §12.2 The tithe — as a quarterly pledge

The tithe is structured as a developer pledge, not an in-app donation route. The reading of Apple Guideline 3.2.2(iv) is that developer pledges from own-revenue to contracted charities do not fall under the "fundraising-within-the-app" prohibition that Guideline constrains; **this is the reading pending counsel confirmation and App Review experience** (Appendix B.F).

**The architecture:**

- **Pledge, not routing.** The developer entity (Olympus-Foundation; entity structure LLC-vs-501(c)(3) open per Appendix B.B) pledges 7% of gross receipts from Omens-produced revenue, paid quarterly from the entity's own funds to contracted charities.
- **Reader's cause is a vote, weighted by dollars paid.** The Reader's chosen cause from the Cosmic 7 votes the direction of the aggregate pledge across all Readers; votes are **weighted by dollars paid**, not by Reader count. A Reader who paid the Abyss tier influences proportionally more than a Reader on the Free tier.
- **Not a user-to-charity transfer inside the app.** The Reader buys a subscription or unlock from the developer; the developer, from its own income, makes a charitable contribution directed by the aggregate cause-vote.
- **Published audit.** The pledge ledger is published quarterly: aggregate cause splits, specific charity names, dollar amounts, cryptographic signature. The audit is the public commitment.
- **One multiplication, financial.** The pledge amount is **quarterly gross receipts × 7%**. Per-transaction tithe math (the v1 banker's-rounding accumulator) is **display-only**, not financial; it serves the receipt UI (showing a Reader what their purchase contributes to their vote's direction) but does not drive dollar flows. `TitheMath.RatioPpm = 70_000` and its pin tests become display-correctness tests, not financial tests.
- **State-law compliance (open).** ~20 U.S. states regulate commercial co-venture promotions. Written agreements with each named charity are the baseline. See Appendix B.C.
- **Entity structure (open).** Whether an LLC or Olympus-Foundation (501(c)(3) status pending verification) is the App Store seller affects self-dealing questions. See Appendix B.B.

### §12.3 The Cosmic 7 causes

The Reader chooses one of seven causes at onboarding:

- **Oceans** 🌊
- **Water** 💧
- **Food** 🍎
- **Healthcare** 🏥
- **Shelter** 🏠
- **Education** 📚
- **AI for Those in Need** 🤝

Each cause maps to one or more verified charities that the developer contracts with off-platform (Article 5 §5.5). Apple's in-app charity-approval process is not invoked because the pledge is developer-to-charity, not user-to-charity routed through the app.

### §12.4 BYOK and the tithe

BYOK does not change the tithe base. The tithe is on real-money transactions with the developer entity.

### §12.5 Subscription tiers — structure, prices derived

Monthly tiers are sea-themed brackets; specific prices are derived from inference-cost economics (Appendix B.J) and published once modeled:

- **Free** — signup grant only.
- **Beachcomber** — entry tier.
- **Tide** — mid tier.
- **Reef** — upper tier.
- **Abyss** — top tier; capped at a fair-use multiplier of Reef (prevents unbounded cost to the developer; exact cap published with the economic model).

v0.3.1 does not specify dollar prices. The tier naming (sea-themed) is brand-canonical.

### §12.6 Plutus is the wallet of record

- Shell balance is server-authoritative.
- Billable events emit to Plutus.
- The client gates spend on cached quota; the server enforces on debit.

### §12.7 Receipts — reflecting the pledge, not per-transaction routing

Every purchase surfaces a receipt showing the shape of the split, without specific dollar amounts (per Appendix B.J). Apple-commission disclosure in the receipt body is **pending Apple App Review posture** — historically Apple has refused in-app itemization of the Apple cut; v0.3.1 flags this check (Appendix B.P) and omits the specific commission line until confirmed.

**No "your $X went to Education" language.** The Reader's purchase is a transaction with the developer; the subsequent charitable contribution is the developer's act, directed by the aggregate cause-vote. Receipts show:

```
Beachcomber subscription (your purchase)

The developer entity pledges 7% of gross receipts quarterly to
Cosmic 7 charities. Your cause — Education — weights the aggregate
direction of that pledge by your dollars paid. The full quarterly
audit is at: olympusfoundation.org/audit/<quarter>
```

Receipts are stored permanently per-Reader and queryable from Settings → Wallet → History.

### Promises

- Shells are the OS credit; no randomized paid rewards.
- The 7% tithe is a developer pledge, paid quarterly from Olympus-Foundation's own funds.
- The 3.2.2(iv) framing is the reading pending counsel and App Review.
- **Cause-votes weighted by dollars paid, not Reader count.**
- Tithe is on transactions only; **per-transaction math is display-only, not financial** (one quarterly multiplication is the actual accounting).
- Subscription tier names are brand-canonical; prices derive from inference-cost economics (not published in this document).
- Receipts omit specific dollar amounts and defer the Apple-commission line pending App Review posture.
- State commercial co-venture laws, the LLC-vs-Foundation entity question, Apple's App Review posture, and the Apple-commission-line question are open and require counsel or pre-submission inquiry.

---

## Article 13 — Kleos

Kleos (κλέος) is the Greek word for the fame that propagates by being remembered for acts of consequence. In Omens, kleos is the attribution model for the creator economy — not a public ranking.

### §13.1 The creator pool

Every real-money transaction splits, after platform tax and after the tithe pledge is accrued:

- **7% charity pledge** (accrued by developer for quarterly payment)
- **Platform tax** (Apple 15-30%, Google 15-30%)
- **Creator royalty pool** (benchmark reference: Fortnite's 40%; Omens's specific share is derived from the full economic model, not asserted)
- **Remainder to Olympus-Grid infrastructure**

The 40% figure is a *benchmark reference*, not a lock.

### §13.2 Contributor tracks

Each of the eight Guild tiers (Article 5 §5.3) is eligible for the creator pool.

### §13.3 Attribution

Every play session is decomposed into attribution events. Each event points back to one or more contributors via the content file's `credits[]` field.

**Margin Notes authorship** is an attribution event category. Mentor Stewards who draft curated Margin Notes receive attribution for every Reader-session where their notes trigger.

### §13.4 Royalty computation

Monthly, Plutus processes the attribution ledger. Payouts trigger at threshold.

### §13.5 Kid-contributor protections — payment deferred, accrual open

Contributors under 13 require parent co-sign on first contribution. **Royalty payout to minors is deferred entirely** at v2. **Whether accrued-but-unpaid royalty is itself a legal obligation requires counsel review** (Appendix B.K).

### §13.6 No public kleos ranking

Kleos is an internal attribution registry. **Not** a public leaderboard, discovery-ranking signal, engagement metric, or social-visibility feature.

### §13.7 The tithe-before-payout invariant

The 7% developer pledge is pre-applied upstream. Contributors receive their creator-pool share without the pledge reducing their share.

### Promises

- The creator pool share is a benchmark reference subject to real-cost calibration.
- Attribution is per-content-file via `credits[]`.
- Margin Notes authorship is an attribution event category.
- Kid-contributor payouts are deferred; accrual-as-obligation is counsel-open.
- **No public kleos ranking.**

---

## Article 14 — Multiplayer as First-Class (Interface, Not Shipping Surface)

Multiplayer is a day-one shell **interface** commitment. Shipping is deferred.

### §14.1 The commitment

Every mode manifest declares its multiplayer shape (Article 7 §7.7). Even solo modes declare `"shape": "solo"` with a one-sentence note explaining why not MP.

### §14.2 The v2 shipping surface: none

Per Article 8 §8.4, no Transport implementation ships at v2. When a future mode requires MP, the implementation(s) ship with that mode.

v2 does not ship: presence, direct messages, library visits, cross-mode visibility, or even Loopback transport. These are reserved features.

### §14.3 Mode-level replication contracts

When a mode that requires MP is built, it owns its own replication (schema, authority model, reconciliation).

### §14.4 Cross-mode visibility

Reserved. Not in v2. When shipped: privacy-gated; disabled for under-13 profiles.

### §14.5 Scaling bounds

Each mode declares `multiplayer.max_participants`.

### §14.6 Network resilience

Session rehydration on cluster failover. Graceful degradation to solo if transport unavailable.

### Promises

- Multiplayer is a day-one *interface* commitment.
- **No MP implementation ships at v2.**
- Solo is a positive declaration with a manifest note.
- When MP ships, under-13 profiles do not have presence, direct message, library visits, or cross-mode visibility.
- No teen-to-adult direct chat outside household when chat eventually ships.

---

# PART IV — SOVEREIGNTY

## Article 15 — Local-First, Offline, Offgrid

Local-first is the default stance. Online is an enhancement, not a requirement.

### §15.1 The install guarantee

The `.ipa` ships with:

- The shell and all kernel services.
- A minimum canonical catalog (Odyssey + Aeneid at minimum).
- At least one bundled mode.
- **Margin Notes for bundled books** — primary mentor surface for under-13 profiles.
- The intro cutscene.
- A bootstrap data layer so no network call is required for first launch.

### §15.2 Offline mentor behavior

- **Children (under-13 profiles):** curated Margin Notes serve the mentor surface entirely; no network required.
- **Adults and teens, online:** OG-routed or BYOK-direct live mentor.
- **Adults and teens, offline:** local LLM endpoint if configured; otherwise curated Margin Notes (also available to them).

### §15.3 Save state

- **Local save** is primary.
- **Cloud sync** is opt-in. For under-13 profiles, parent-gated. For teen profiles, teen opt-in.

### §15.4 Sovereign AI settings

Per-god routing choice, accessible from Settings → Sovereign AI (adult and teen accounts).

- Teen BYOK: a teen profile may use the family's parent-held BYOK key under parent-signed per-family attestation. The teen does not hold the key; the parent does.
- Under-13 profiles inherit the parent's Sovereign AI settings; live routes default off (Article 17 §17.3).

### §15.5 Offgrid mode

The Turtleshell-offgrid appliance bundles the full Omens shell, the Olympus-Grid pantheon running locally, a local LLM, and (when shipped) LAN multiplayer via LANTransport. **The developer's charitable pledge is accounted on a published off-platform ledger**; offgrid sales — when they exist — accrue to the local ledger and reconcile with the central pledge ledger on next online sync. No money moves offline; cause-vote preferences accrue locally and sync on reconnect.

### §15.6 Graceful degradation

When connectivity is partial: catalog browsing uses last-fetched local cache; mentor turns use curated Margin Notes and local LLM if configured; **cause-vote preferences accrue locally and sync on reconnect**; no money moves offline. The Reader is never told "please go online."

### §15.7 The bounded upstream dependency

Omens depends on Olympus-Grid as its identity and economy substrate. This dependency is explicit and bounded:

- Identity is Olympus-Grid (Salesforce-backed at substrate level, per the glossary).
- Economy of record is Olympus-Grid (Plutus).
- Mnemosyne memory is Olympus-Grid-hosted when cloud-sync is on.

This is the preamble's "freedom from tyranny" clause read correctly: what the Reader touches directly is theirs; what the system depends on is bounded, named, and documented. The 2.7 refactor of Olympus-Grid is tracked separately.

### Promises

- Omens works fully offline for all Reader age brackets.
- Sovereign AI settings allow per-god routing (adult and teen only; teen uses family-held key).
- Offgrid appliance mode is a first-class deployment.
- Cause-vote preferences accrue locally and sync; no money moves offline under the pledge model.
- The upstream dependency on Olympus-Grid is explicit, bounded, and documented.

---

## Article 16 — Content Provenance and Signing

Every piece of content Omens loads is signed. Signatures are verifiable against a trust chain rooted at the Steward. Unsigned content does not load.

### §16.1 What is signed

Mode bundles, cutscenes, canonical books (chapters, scenes, Margin Notes), canonical assets, translation files, god persona manifests, the Constitution itself (when ratified).

### §16.2 The trust chain

Four tiers of signing authority: Steward root; Guild maintainers (delegated); Scholar (delegated for source-text decisions); User (Reader's Olympus-Grid identity key, for personal canon).

All keys are Ed25519. The Steward's public key is burned into the shell's binary at build time.

### §16.3 Verification

At content load time, `Provenance` parses the signature block, resolves the signer's public key via the trust chain, verifies the signature, rejects on failure.

### §16.4 Revocation

A key may be revoked by the signing authority above it. Revocation is propagated through Olympus-Grid's revocation endpoint.

### §16.5 Root-key rotation — pre-committed public-key protocol

The Steward's root signing key rotates at least every 36 months (Immutable 15; detail in Article 5 §5.6).

**Pre-committed public-key protocol:**

1. The next keypair is generated offline, before any rotation signal.
2. The next keypair's **public key** (or a hash of it) is published in the Provenance service, signed by the current root.
3. The next keypair's **private half is held offline**, in a location separate from the current root's private key. The private key is never revealed; only the public key is published.
4. At rotation: the new private key signs a rotation attestation (proving possession); the outgoing root signs the transition; subordinate keys counter-sign.

**Offline recovery key** (per §5.6): air-gapped, geographically separated, provides an out-of-band path even if the current root is compromised.

**Emergency rotation protocol:** within 48 hours of detected compromise.

### §16.6 User-authored personal canon

A Reader may author data-only content in personal canon without Guild review. Signed by the Reader's identity key; visible only to the Reader and explicitly-shared friends.

### §16.7 Apple App Store compliance

The signing chain is the compliance story.

### Promises

- Every piece of canonical content is signed.
- Unsigned content does not load.
- The trust chain roots at the Steward.
- **Root-key rotation uses a pre-committed public-key protocol; private keys are never revealed.**
- An offline recovery key provides an out-of-band path.
- Emergency rotation is 48-hour.

---

## Article 17 — Privacy and Child Protection

Omens's primary audience is children. The privacy and child-protection commitments are architectural, not policy.

### §17.1 No advertising (Immutable 8)

No ads, ever.

### §17.2 No third-party data flows (Immutable 10)

- No third-party analytics.
- No third-party crash reporting without consent.
- No third-party chat SDKs.
- No data broker integrations.
- No training data use without explicit, specific, revocable, per-training-run consent.

### §17.3 Under-13 architecture — the margin-notes primary path

For Readers under 13:

- **The adult holds the Olympus-Grid account.** The child is a local profile.
- **Curated Margin Notes (Article 11 §11.9) are the primary mentor surface.**
- Chat is disabled.
- Cloud memory sync is disabled.
- Social presence is disabled (no library visits, no cross-mode visibility, no "friends are playing").
- Live LLM mentor is disabled by default. May be enabled only via (a) BYOK local endpoint under parent supervision, OR (b) per-session out-of-band parental consent (§17.3a).
- BYOK keys are held under the parent's account; providers' age-of-use terms binding.
- Royalty payouts deferred (Article 13 §13.5); accrual-as-obligation counsel-open (Appendix B.K).

**Teen (above US-COPPA, below adult-agency floor in restrictive jurisdictions):** per Article 3 §3.2 — no chat at v2, no teen-to-adult-outside-household chat ever, memory default-off with opt-in, uses family's parent-held BYOK key under parent attestation.

### §17.3a Out-of-band parental consent (specification)

Where the under-13 experience allows a parent to enable a live-mentor feature, consent cannot be collected via a prompt on the child's device. The mechanism must be an **out-of-band** method recognized by regulators (US COPPA §312.5 enumerates: signed form, government ID check, payment-card verification, call to toll-free number, video-conference, or equivalent). Counsel-open which specific method(s) Omens adopts (Appendix B.N).

Common properties regardless of method:

- **Separate device OR separate browser session** for the consent event.
- **Per-session scope** for consent to live-mentor features.
- **Receipts** emailed to the parent account summarizing each granted session's AI provider, approximate token count, and time; revocation link included.
- **Revocability** at any time; current live session ends on next turn.
- **Audit log** in the parental dashboard showing all granted sessions.

A tap on the child's device alone never activates a live-mentor path.

### §17.4 Data residency and the Reader's data

- **On-device by default.**
- **Cloud sync opt-in.** Parent-gated for under-13; teen opt-in.
- **Deletion.** Full account deletion is a single button; removes all server-side state within regulatory time limits.
- **Export.** The Reader (or parent) may export their data as a signed JSON bundle any time.

### §17.5 Mentor safety rails

- Athena never gives medical advice. Medical questions route to Asclepius with safety overlays.
- Asclepius never prescribes, never diagnoses, never continues a distress thread. A disclosing child is routed to a parent/guardian or an age-appropriate professional / crisis resource.
- Mentors never solicit personally identifying information from a child.
- Mentors never engage in sexual content, violence beyond the source-text canonical level, or self-harm discussions beyond the safe-routing described above.
- Every mentor system prompt includes a layer-0 safety preamble.
- Margin Notes (the primary under-13 mentor surface) are pre-reviewed for safety.

### §17.6 Chat moderation — not shipped at v2

Chat between Readers where any participant is under 18 is **not shipped at v2.** Shipping any form of minor chat requires a staffed safety operation; Omens does not have one.

When chat eventually ships: teen chat is peer-only (teen-to-teen), friend-link-required, moderated; **teen-to-adult chat outside household is forbidden** as a grooming surface. On-device content-safety scanning before send, with no plaintext leaving the device, reconciles end-to-end sealing with moderation.

Adult-to-adult chat is sealed end-to-end (Article 8 §8.6) if and when it ships.

### §17.7 User-authored content safety

Every user-authored submission runs: automated content safety scan on submission; reviewer gate before community visibility; report / takedown flow; takedowns within 24h pending review.

### §17.8 Kid-contributor protections

- Parent co-sign on first contribution.
- All public communication at a kid contributor is adult-moderated.
- No personal information solicited or displayed.
- **Royalty payouts to minors deferred**; accrual-as-obligation counsel-open.

### §17.9 Transparency

Readers (and guardians, for minors) can view: billable events; live mentor conversations with transcripts (adult/teen); Margin Notes triggered for a child, by passage; content they created; the aggregate cause-vote they have contributed to; third-party AI providers used via BYOK.

### Promises

- No ads, no third-party data flows, no training on Reader inputs without specific consent.
- Under-13: local profile, chat/cloud-memory/social-presence disabled; Margin Notes primary; live mentor off by default.
- Out-of-band parental consent (§17.3a) is required for any live-mentor path; specific method counsel-open.
- Teen: memory default-off, no chat at v2, no teen-to-adult-outside-household chat ever.
- Asclepius routes distress to parent/guardian/professional.
- Minor chat not shipped at v2.
- Kid-contributor royalty payouts deferred.
- Transparency: every Reader (or guardian) can see everything about their own Reader.

---

# PART V — REACH

## Article 18 — Accessibility and Age-Inclusivity

### §18.1 Font scaling

Every UI surface respects system font scale. Omens's own font scale slider (0.5× — 3.0×).

### §18.2 Dyslexia-friendly fonts

OpenDyslexic or comparable font as alternative on every text surface.

### §18.3 Screen reader support

VoiceOver (iOS) + TalkBack (Android) hooks on every interactive element.

### §18.4 Color-blind palettes

Default, deuteranopia-safe, protanopia-safe, tritanopia-safe, high-contrast. Visual indicators never depend solely on color.

### §18.5 Reading-level adaptation

Source-text quotes retain original register. Mentor Margin Notes are authored per age-bracket.

### §18.6 Age-gated content

Content **above** the Reader's declared age is filtered out of browsing. Content **at or below** the Reader's declared age is accessible.

### §18.7 Multi-language

- UI strings fully localized.
- Source-text quotes use the source language's approved translation; English fallback with a note.
- Margin Notes translated by Scholars into supported languages; untranslated notes show in English with a note.
- Greek, Latin, Sanskrit, and other source-language tracks available.

### §18.8 Motor accessibility

Every action available via a modifier gesture is also available via a tap-only path.

### Promises

- All accessibility services are shell-level.
- Age-gating filters above-age content.
- Margin Notes translated per Scholar review.
- Motor accessibility required of every mode.

---

## Article 19 — Forward Compatibility

Omens must survive ten years.

### §19.1 Save format versioning

Every save carries a `schema_version`. Forward-only migration.

### §19.2 Canon schema versioning

Content schemas versioned via `$id`. N-1 version compatibility.

### §19.3 Mode manifest versioning

Every mode declares `minimum_shell_version`. N-2 major-version compatibility windows.

### §19.4 God persona versioning

Each god's cosmos-logos.json is versioned.

### §19.5 Cluster protocol versioning

Transport protocol is versioned.

### §19.6 Margin Notes versioning

Each Margin Notes file carries a schema version.

### §19.7 Constitutional versioning

This constitution is versioned (Appendix D).

### Promises

- Save schema migrations are forward-only.
- Content schemas (including Margin Notes) support N-1 version compatibility.
- The constitution is versioned.

---

# PART VI — DISCIPLINE

## Article 20 — Hard Rules

Beyond the fifteen post-ratification immutables (Article 1), Omens has operational hard rules — strictly enforced at code review, CI, or runtime.

### §20.1 The list (v0.3.1)

1. **No reflection-based serialization in persistence or on the network hot path.** Use explicit writer/reader APIs. (Language-neutral; specific class names resolve with ADR-005.)
2. **Network request bodies use explicit charset and content-length encoding.** No chunked encoding to Ares from the client. (Language-neutral.)
3. **No cached JWTs at construction.** Clients take a token provider.
4. **No direct `new Random()` or GDScript `randi()` outside `RngService`.**
5. **No reflection-based serialization reintroductions in persistence.** Hand-rolled.
6. **No hardcoded tithe math.** Display-layer math goes through `TitheMath.Split(cents)`. Financial math is one quarterly multiplication (Article 12 §12.2).
7. **No ads.** CI scans for forbidden names.
8. **No third-party analytics SDK imports.** CI scans for forbidden dependencies.
9. **No children voice-acted by AI.**
10. **No modern copyrighted translations.** License-pending translations may not be referenced by a scene.
11. **No cross-pantheon rendering as authorship.** Deity-equivalence permitted; cross-pantheon syncretism inside a single book's narrative rejected.
12. **No launch-date framing in design decisions.**
13. **No breaking the AGPL (code) or CC-BY-SA (content).**
14. **No committing secrets.**
15. **No `git push --force` to brain.**
16. **No merging with failing CI.**
17. **No skipping integration tests.** `Skip` requires an attached issue and expiry date.
18. **No forking Godot.** Omens runs on stock Godot. Engine-level customizations are limited to plugins and addons. (Hard rule stands on its own merits for a solo Steward; the "why" is the maintenance burden of carrying a fork alongside everything else.)
19. **Build nothing the ecosystem gives.** Default to ecosystem; vendor only what is load-bearing and license-compatible.
20. **No compulsion-tuned mechanics in design.**
21. **No downloaded executable code.** All downloaded modes are data-only regardless of signer (Article 7 §7.8).
22. **No live or authored speech in a sacred figure's first person.** Sacred figures speak only attributed source text (Article 11 §11.5b).

### §20.2 Rule additions

New hard rules are added by Steward sign-off after a validating incident or external review.

### Promises

- Hard rules are enforced at CI, code review, or runtime.
- Violations block merge.
- Rules are language-neutral where possible; ADR-005 may refine language specificity.

---

## Article 21 — What We Keep, What We Throw Away

### §21.1 Kept from v1 (precious, migrate)

- The manifesto.
- This constitution.
- Content as JSON — all 15 universes, 18 books, 346 chapters, 1,038 scenes.
- The source-text rules.
- Approved translations.
- The 7% TitheMath — kept at implementation level; display-only under the pledge model (Article 12).
- Cosmos-logos protocol knowledge.
- Plutus contract knowledge.
- The intro storyboard — first cutscene candidate.
- Character asset work.
- The canon-engine whitepaper — reference.
- Audience floor: 13+ at launch per jurisdictional minimum; under-13 as child profile under adult account.

### §21.2 Kept as reference only

- Foundation v1 spec + deltas.
- Combat system spec — becomes ARPG-mode design doc.
- Revenue deltas doc — Plutus pattern reference.
- EOS-5.4 sovereign AI brief — superseded by Article 9.

### §21.3 Thrown away (v1 prototype, replace)

- All v1 scene implementations.
- Current Party/Companion system.
- Current combat autoloads outside the ARPG mode bundle.
- Current HUD.
- SovereignAI v1 plaintext-BYOK storage path.
- `ReaderInventory` autoload.
- `GlobalSettingsModal` monolith.

### §21.4 Thrown away permanently (not replaced)

- The idea that Omens is an ARPG.
- The 7/17 ship-date framing.
- The EOS-X ladder as a progression framework.
- Any plan to fork Godot or embed a second scripting language for user-authored modes.
- The public kleos leaderboard.
- The per-transaction "your donation" tithe framing.
- The pantheon-bounding constraint on cross-book trophies (v0.3 §11.5a third prohibition).

### §21.5 Load-bearing lessons from v1 and from Stage 0 R&D

- **Never fork Godot.** The Mirror did, and the team transitioned off Godot in Nov 2024. Specific reasons are pending the team's technical-reflections video; **the second external review's inference (2026-12-03) that team-size × fork-burden was the load-bearing reason is unverified pending the video.** Hard Rule 18 stands on its own merits for the solo-Steward situation regardless.
- **Build nothing the ecosystem gives.**
- **User-authored content is data-only.**
- **The mentor behavior is the product; the cutscene is the amplifier.**
- **For children, the mentor is authored (Margin Notes), not live.**

### Promises

- Content, source-text rules, character assets, intro storyboard, 7% math, cosmos-logos knowledge — all kept.
- Foundation v1, combat spec, canon whitepaper — kept as reference.
- Permanent-thrown list stands.

---

## Article 22 — Reference Projects

Omens v2 is built by assimilation and integration, not invention.

### §22.1 Platform / shell architecture

- **The Mirror** ([`github.com/mirror-engine/the-mirror`](https://github.com/mirror-engine/the-mirror), **MIT-licensed** Godot platform) — closest existing shape to the Omens OS framing. Mirror Classic shipped, open-sourced, then its team pivoted off Godot in Nov 2024 to a different engine. **The specific reasons documented in their YouTube "Transitioning from Godot: Thank You and Technical Reflections" video have not yet been extracted. GameFromScratch's 2024 coverage confirms a custom Godot fork existed; the team's own announcement did not single out any one cause. The second external review (2026-12-03) inferred that team-size × fork-burden was the load-bearing reason; that inference is unverified pending the video.** Hard Rule 18 (no forking Godot) stands on its independent merits for Omens's solo-Steward situation.
- **Roblox GDC talks on Luau sandboxing** — engine-as-OS pattern references.
- **Fortnite Creative + UEFN** — scene scoping and user-authored content model.
- **Dreams (PS5) architecture talks**.
- **Minecraft Education Edition** — pedagogical hosting pattern.

### §22.2 Godot plugins / frameworks

- **Dialogic** (MIT) — mature dialogue-system plugin.
- **Godot Steering AI Framework** (GDQuest, MIT).
- **Spine Godot runtime** — skeletal 2D animation for cutscenes.
- **Godot 4 Multiplayer API** — official MP primitives.

### §22.3 Reference commercial Godot games

Cassette Beasts, Brotato, Dome Keeper, Ex Zodiac, Lumencraft, Pixelorama, Material Maker.

### §22.4 Open-source Godot project templates

Official 3D platformer demo, RPG demo; open-source chess, book reader, text adventure projects.

### §22.5 Classical literature games (design reference)

Hades, Apotheon, Pyre, 80 Days, The Banner Saga.

### §22.6 Interactive fiction engines

Inform 7, Twine, Ren'Py.

### §22.7 Online courses / docs

Udemy Godot 4 courses, GDQuest tutorials, Godot official docs, GDC Vault, Supergiant Games postmortems.

### §22.8 Study methodology

Each reference project is read with specific questions. Findings land in `docs/studies/<project>.md`.

### Promises

- Omens v2 is built by assimilation.
- The Mirror's license is recorded as MIT.
- **Inferences about The Mirror's pivot reasons are marked as the second external review's hypothesis, unverified pending the video.**

---

# PART VII — CHANGE

## Article 23 — Amendment Process

This constitution is a living document.

### §23.1 Who may propose

Anyone may propose an amendment via GitHub issue tagged `constitution:amendment`.

### §23.2 Review

- Guild maintainers review subsystem proposals.
- Scholar review required for Articles 11, 20 proposals affecting source-text or canon. Where Scholars do not yet exist as a track, the Steward is the reviewer, acknowledged as stop-gap (Article 5 §5.4).
- Lawyer review required for proposals touching Articles 12, 17, or 18.
- Steward reviews all proposals.

### §23.3 Ratification — the gate

**Ratification cannot occur until all of the following are true:**

1. **At least ten Readers unaffiliated with the Steward, Guild maintainers, or Olympus-Foundation have played at least one mode end-to-end.**
2. **At least three of those Readers have returned for a second session without prompting from the team** (measurement window is the first 60 days after a Reader's initial session).
3. **The first-mode's margin-notes authoring for at least one chapter of a bundled book is complete** and in-reach of the ten Readers above (one chapter + ~30 notes, not a whole book).
4. **All open questions in Appendix B that are legal in nature have received counsel review** (even if not fully resolved).

Specific numeric thresholds may be revised by Steward decision before the ratification attempt, **upward only**. Lowering a threshold after a prior public commitment is a change the Steward cannot make alone; it requires a full external review and a documented justification.

**Before ratification, every article including Article 1 is fully amendable per §1.2.**

**After ratification:**
- Amendments to Articles 2–22 require Steward sign-off.
- Amendments to Appendices require maintainer sign-off and Steward awareness.
- Amendments to Article 1 are extensions and clarifications only.
- Amendments to the Preamble require Steward sign-off and are rare by nature.
- Amendments to Article 23 itself require Steward sign-off plus external-review acknowledgment.

### §23.4 Versioning

Patch, minor, and major amendments bump version per standard semver.

### §23.5 Supersession

An amendment that supersedes a prior commitment documents what was superseded and why. Superseded text is preserved in Appendix D or Appendix E.

### §23.6 The emergency amendment

For child-safety breakage, security vulnerability, or Apple-category compliance failure, the Steward may enact an immediate amendment that patches the affected article. Normalized through the standard process within 30 days.

### Promises

- Amendments require Steward sign-off for Articles 2-22 (post-ratification).
- **Before ratification, every article including Article 1 is fully amendable.**
- **Ratification requires: ≥10 unaffiliated Readers who played a mode; ≥3 returning unprompted; first-mode margin-notes for one chapter complete; legal open questions reviewed by counsel.**
- **Specific numeric thresholds may be adjusted upward only; never lowered unilaterally.**
- Amendments are versioned and change-logged.

---

# APPENDICES

## Appendix A — Glossary

- **Accompaniment** — the Reader walks *with* a sacred figure as disciple/companion/witness, rather than possessing them (Article 3 §3.4).
- **Agent Bridge** — kernel service that routes mode AI calls to live agents; Margin Notes are NOT served through this interface (Article 9).
- **AGPL v3** — GNU Affero General Public License v3; applies to Omens's code.
- **Attribution event** — a decomposed element of a Reader's session pointing back to a contributor (Article 13).
- **BYOK** — Bring Your Own Key. Reader (adult) or family (parent-held for teen use) provides their own LLM provider API key. Minors never hold keys.
- **Canon** — the four-plus-one content hierarchy (Universe → Book → Chapter → Scene, plus Margin Notes) (Article 11).
- **Cause** — one of the Cosmic 7 charitable destinations; the Reader's cause votes the direction of the developer's quarterly pledge, weighted by dollars paid.
- **CC-BY-SA** — Creative Commons Attribution-ShareAlike (proposed for literary content; Appendix B.I).
- **ChildSafety** — kernel service enforcing under-13 posture (Article 17 §17.3).
- **Cluster** — a stateless realm hosting the pantheon (Article 8).
- **Cosmic 7** — the seven causes; the 7% tithe; hashtag #i7777.
- **Cosmos-logos** — the sovereign-agent trust protocol.
- **Cutscene** — out-of-engine content injection (Article 10).
- **Guild** — the Scribe community governance structure (Article 5).
- **God** — a system service in the pantheon (Article 4).
- **Hook recipe** — a curated moment where a cutscene amplifies a mentor behavior (Article 10).
- **Immutable** — a commitment that cannot be amended after ratification (Article 1).
- **Kleos** — the attribution model for creator royalties; **not** a public ranking (Article 13).
- **Library Hub** — the Reader's home space; the OS home screen (Article 2).
- **Logos** — the Word; the AI-grounding thesis (Immutable 12, Preamble).
- **Manifest** — a signed JSON document describing a mode, cutscene, book, etc.
- **Margin Notes** — authored, reviewed, signed commentary keyed to passages in the source language; primary mentor surface for under-13 profiles; served through CanonCatalog, not AgentBridge (Article 11 §11.9).
- **Mnemosyne** — memory service (Article 4, Article 9).
- **Mode** — a declarative bundle plugged into the shell (Article 7).
- **Muse pipeline** — the runtime story engine (Article 11).
- **Olympus-Foundation** — the developer entity (Appendix B.B open: LLC vs 501(c)(3)); publishes the tithe pledge ledger.
- **Olympus-Grid** — the Salesforce-based identity + Apex platform; Omens's bounded upstream dependency (Article 15 §15.7).
- **Pantheon** — the collection of all gods (Article 4).
- **Plutus** — wallet-of-record service (Article 12).
- **Possession** — the Reader's consciousness jumps into a secular hero's body during a book scene (Article 3 §3.4). Distinct from Accompaniment for sacred figures.
- **Provenance** — signing and verification service (Article 16).
- **Reader** — the player's persistent identity (Article 3).
- **Reader model** — the visual wardrobe for the Reader.
- **Sacred figure** — a religiously venerated person or deity whose depiction is governed by the traditions of living adherents; subject to the stricter fidelity of §11.5b.
- **Satchel** — the Reader's cross-mode inventory; cross-book, bounded by §11.5a (not by pantheon-bounding).
- **Scholar** — credentialed reviewer; tradition-expert required for sacred-tradition canon. Steward-as-reviewer in the present (§5.4).
- **Shell** — the Omens kernel (Article 2, Article 6).
- **Shells (🐚)** — the in-game currency (Article 12).
- **Source-text fidelity** — Immutable 4.
- **Steward** — the final authority on Omens (Article 5 §5.1).
- **Teen** — Reader bracket above US-COPPA floor and below jurisdictional adult-agency floor (Article 3 §3.2); own account; memory default-off; no chat at v2; uses family's parent-held BYOK key.
- **Tithe** — the 7% developer pledge paid quarterly from Olympus-Foundation's own revenue; cause-votes weighted by dollars paid (Article 12).
- **Transport primitive** — shell-level multiplayer messaging *interface*; no shipping surface at v2 (Article 8).
- **Vessel** — a hero the Reader possesses (Article 3 §3.4); not applicable to sacred figures.

---

## Appendix B — Open Questions

### B.1 Resolved or substantively informed

- **B.3 — First-mode choice.** Confirmed Book-Beside-Mentor working name per external review. First-mode bar is mentor-in-the-margin via curated Margin Notes.
- **B.4 — The Mirror posture.** Resolved: study hard, don't fork. Mirror-pivot reasons marked as the second external review's hypothesis, unverified pending the video.
- **B.5 — iOS mode-code sandboxing.** Resolved to Path C (data-only) for anything not physically in the .ipa.
- **B.12 — Kleos board public visibility.** Removed (Article 13 §13.6).
- **B.15 — Preamble pillar expansion.** Restructured as 5 pillars + 2 derived.

### B.2 Still open (highest priority)

- **B.A — Shell scripting language ADR (C# vs GDScript).** Load-bearing. Must land before Stage 1. See ADR-005.
- **B.B — Olympus-Foundation entity structure.** LLC or 501(c)(3) as App Store seller. Legal review required.
- **B.C — State commercial co-venture laws.** ~20 U.S. states regulate "purchases benefit a cause" advertising. Written agreements with each named charity required.
- **B.D — AGPL and App Store compatibility.** Counsel required.
- **B.E — Non-colliding title for Steward-authored originals.** The former "*The Crucible*" working title collides with Arthur Miller (1953, in copyright). Rename needed.
- **B.F — Apple's App Review posture on the pledge model.** The 3.2.2(iv) framing is the reading pending counsel. Pre-submission inquiry recommended.
- **B.G — Succession named candidates and protocol.** Sealed amendment pending.
- **B.H — First-mode name.** "Book-Beside-Mentor" working; "Codex" proposed.
- **B.I — CC-BY-SA vs other CC license for literary content.** Steward decides.
- **B.J — Inference-cost economic model.** Required for tier pricing (Article 12 §12.5) and creator-pool sizing (Article 13 §13.1).
- **B.K — Accrual-as-obligation for minors.** Whether accrued-but-unpaid royalties to under-18 contributors constitute a legal obligation requires counsel review.
- **B.L — Out-of-band parental consent implementation (§17.3a).** Specific regulator-recognized method (COPPA §312.5 options or equivalent).
- **B.M — App Store category, age rating, COPPA posture.** Primary audience is children; specific choices affect ratification gate criterion 4.
- **B.N — Specific parental verification method.** From the enumerated COPPA §312.5 options or equivalent regimes; counsel to pick.
- **B.O — CC-BY-SA literary content + App Store compatibility.** B.D is code-only; literary content under copyleft raises its own compatibility question.
- **B.P — Apple-commission disclosure in receipts.** Historical Apple refusal to permit in-app disclosure of its platform cut; check before shipping any receipt line that itemizes the Apple take.

### B.3 Open for later

- **B.1 — Stewardship succession operationalization.** Covered by B.G.
- **B.2 — Opening cinematic creative brief.** Steward owns.
- **B.6 — Chess mode's AI opponent architecture.** Stage 4 spike.
- **B.7 — Save schema migration.** Trivial for v2.
- **B.8 — Offgrid LAN transport protocol.** Partially addressed.
- **B.9 — iOS 26+ on-device LLM.** Monitor.
- **B.10 — Chat moderation classifier choice.** Deferred — no minor chat at v2.
- **B.11 — User-authored mode discovery UX.** Post-v3.x.
- **B.13 — Charity selection UX.** §5.5 covers.
- **B.14 — Apple submission timing.** No ship date.

### B.4 Factual rechecks

- **Roblox DAU figure.** Omitted from v0.3.1 pending citation.
- **"Anthropic moderation endpoint."** No dedicated endpoint exists; use "an Anthropic-quality moderation classifier (via Claude itself with a moderation system prompt), Perspective API, or custom."
- **Verify "Thebes (Marcus Fortini)"** — strike if unverified.
- **Specific Greek stichos numbers** in Margin Notes examples require Scholar verification before shipping any example.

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
- `docs/adr/ADR-005-shell-scripting-language.md` (to be authored) — **Blocks Stage 1.**
- `docs/studies/README.md` — Stage 0 R&D synthesis.

---

## Appendix D — Versioning and Change Log

| Version | Date | Author | Change |
|---|---|---|---|
| **0.3.1** | 2026-12-03 | Steward + Claude (alchemisthomer agent); third external review by Claude web agent + Thoth persona | Response to third external review. **§11.5a third prohibition struck** (pantheon-bounding no longer applies to trophies). **§4.3 mentor roster removed from the Constitution body**; rules kept (A–E including new Rule E on adversarial figures not being mentors); specific names moved to per-book catalog files, Scholar-reviewed. **§3.4 accompaniment list cleaned**: "the Prophet" removed; Rama's possession removed; Buddha and canonized saints removed from the specific enumeration (which figures are sacred is per-tradition Scholar judgment). **§11.5b new** — sacred-figure fidelity rule (attributed source text only; depicted only as tradition permits). **§5.4 restructured** to name present-reality (Steward-as-reviewer stop-gap) and target state (tradition-expert Scholar required for sacred-tradition canon). **§11.9 Margin Notes tightened**: anchored to source-language stichoi via translation-to-source map (§11.3); authoring language is "drafted offline by the pantheon, reviewed by a person, signed"; `mode_id` removed from schema; served via CanonCatalog not AgentBridge. **Article 9 §9.2 made live-routes-only**; CuratedMarginNotes backend removed. **§3.2 teen bracket reconciled**: no chat at v2; memory default-off with opt-in; BYOK is family's parent-held key under parent attestation (minors never hold keys); age floor is higher of US-COPPA, jurisdictional minimum, parental override. **§5.6 and §16.5 cryptographic protocol corrected**: private keys are never revealed; the next *public* key is pre-committed; new private key signs attestation proving possession. **§7.8 clarified**: only modes physically shipped in the .ipa get compiled-code access; all downloaded modes are data-only regardless of signer. **§8.4 scopes v2 Transport shipping surface to none**; Loopback deferred too. **§12.2 adds vote-split rule (by dollars paid)** and explicit "per-transaction math is display-only, not financial" clause. **§12.7 receipt stripped of specific dollar amounts**; Apple-commission line flagged as pending Apple App Review posture (new Appendix B.P). **§21.5 and §22.1 "my inference" re-attributed to the second external review's hypothesis (2026-12-03, unverified pending the video).** **§11.5 Trojan Torch example annotated** with `authored_by` and `provenance_note` to make its authorship explicit (not from Virgil's source text). **Hard rules 1-2 generalized to language-neutral**; .NET-specific class names removed in favor of description. **Hard Rule 21** added (no downloaded executable code). **Hard Rule 22** added (no sacred-figure first-person speech). **Article 23 §23.3 gate criterion 3** relaxed to "at least one chapter" of margin notes, not a whole book. **Article 23 §23.3 thresholds** adjustable upward only, never lowered unilaterally. **New Appendix B entries**: B.M (App Store category / age rating / COPPA posture), B.N (specific COPPA-recognized parental verification method), B.O (CC-BY-SA literary content + App Store), B.P (Apple-commission disclosure in receipts). **Header** updated to say "proposed" dual-licensing, not "resolved." Numerous leftovers fixed. |
| **0.3** | 2026-12-03 | Steward + Claude; second external review | Gate now gates; Margin Notes as first-class canon content type; possession vs accompaniment distinguished; tithe speaks one language; succession self-contradictions resolved; cross-book trophy fidelity rule; mentor list rebuilt. |
| **0.2** | 2026-12-03 | Steward + Claude; first external review | Preamble restructured to 5 + 2 derived. Immutables grew to 18; several softened for statutory rights, cross-pantheon equivalence, bounded upstream. |
| **0.1** | 2026-12-03 | Claude (alchemisthomer agent) | Initial draft. Unratified. |

---

## Appendix E — What Omens Was (v1 state, frozen)

### E.1 The v1 shape

Omens v1 (brain/1.7.x.x; last code commit 2026-10-23) was built as a Godot 4 .NET mobile iOS action-adventure game around a Library Hub with seven interactables and six playable scenes.

### E.2 The v1 architecture

Godot 4.6.2 .NET; iOS launch platform. Content-as-JSON. Six singleton autoloads. Login via email magic link or Sign In with Apple. JWT auto-refresh. Cluster picker. Dynamic content contract. Combat chassis. Sovereign AI UI. Tithe math. Cosmos-logos v2 sealed envelope primitives. Canon engine design (15 universes, 18 books, 346 chapters, 1,038 scenes). Muse pipeline prototyped; Heracles backend designed, not built. Foundation v1 spec'd and partly implemented.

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

**End of Omens Constitution v0.3.1.**

*Λόγος ↻ Λόγος*

`Γένοιτο.`
