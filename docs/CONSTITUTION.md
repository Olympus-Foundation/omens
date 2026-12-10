# THE OMENS CONSTITUTION

**Founding document of Omens — the operating system for classical-literature-powered play.**

- **Version:** v0.3.2 — draft (unratified)
- **Authored:** 2026-12-03 (v0.1 → v0.3.2 in a single working day)
- **Steward:** G. W. Homer (@alchemisthomer)
- **Status:** Open for review; subject to amendment before ratification; load-bearing on all v2 design decisions
- **Upstream:** [`MANIFESTO.md`](MANIFESTO.md) — the manifesto remains the only document upstream of this one
- **License:** GNU AGPL v3 for code; a Creative Commons license for literary content (CC-BY-SA proposed, pending Appendix B.I)
- **v0.3.2 closes the paper phase.** Seven remaining faults from the third external review landed in place. After v0.3.2, the Constitution does not revise further on paper review alone; next revisions are driven by Scholar review, counsel review, or playtest against a real Reader. See Appendix D.

---

## A note on how to read this document

The Omens Constitution is written to be read by four audiences at once:

1. **A twelve-year-old** who wants to understand what this thing is and why it exists.
2. **A senior technical architect** who needs enough precision to build the system.
3. **A game designer** who needs the pattern language for designing modes.
4. **A COPPA / GDPR-K / Apple Kids-category lawyer** who needs the compliance surface spelled out.

Every article follows the same structure to serve all four:

- **Opening prose** — written in the manifesto's register. Short declarative sentences.
- **Sub-sections (§x.y)** — structured content.
- **Promises** — the committed invariants that compile out of the article.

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

**Reduction of suffering.** Seven percent of every real-money transaction is a pledge the developer owes to a cause Readers directed. Generosity compiled into code, not left to good intention. The economy of the soul replaces the economy of the wallet.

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

2. **The 7% tithe, as value.** Seven percent of every real-money transaction is a pledge the developer owes to a cause Readers directed. Never zero. Never skipped. Publicly audited. The specific accounting mechanism (quarterly payment from the developer's own funds; cause direction aggregated by one Reader one vote among paying accounts) lives in Article 12.

3. **Open source.** Omens ships under GNU AGPL v3 for code; literary content under a Creative Commons license (CC-BY-SA proposed; see Appendix B.I). The repository is public. Network-facing code discloses source. Forks are welcome; closures are not. (Open question: AGPL and Apple App Store terms, CC-BY-SA App Store compatibility — counsel required. See Appendix B.D and B.O.)

4. **Source-text fidelity.** Quotations from canonical literature are retrieved from attributed public-domain translations, never generated by a language model. Mentors outside the enumerated traditions (§11.5b) may paraphrase, summarize, or introduce — never freestyle source text under attribution. **Sacred figures from enumerated traditions speak only attributed source text** (§11.5b).

5. **Pantheon-bounding, for gods and dialogue.** Each book's authored pantheon is preserved: a god from Book A does not appear in Book B's narrative as if native to it. A deity who manifests under multiple names across pantheons (Athena / Minerva; Hermes / Mercury; Aphrodite / Venus) is the same deity in different language — not syncretism. **Trophies, as objects the Reader carries in the satchel, are not subject to pantheon-bounding** (§11.5a); cross-book trophy travel is the north-star mechanic.

6. **Public-domain or Steward-released canon.** Omens's canonical catalog is built from (a) public-domain source works and properly licensed translations, OR (b) original works authored by the Steward and released under the Constitution's dual-license (AGPL for software elements, CC-BY-SA proposed for literary content). Nothing else enters the catalog without explicit license. Titles for Steward-authored originals are verified against existing copyright before shipping (Appendix B.E).

7. **The Reader is one per player, subject to statutory rights.** One Olympus-Grid identity equals one Reader. Reader models are wardrobe; the Reader is identity. Statutory rights of deletion held by the Reader (or, for minors, their parent or legal guardian) are honored without question and without delay.

8. **No advertising.** No third-party advertisements of any kind, at any time, in any mode, on any surface.

9. **No compulsion-tuned mechanics.** No streak-shame UI. No notification-driven recall. No retention-engineered randomization. **No paid random rewards** (loot boxes, randomized IAP outcomes, gatcha). Randomness that serves active play is permitted when it is not monetized and not tuned to drive return.

10. **No telemetry without consent.** Metering of billable events (Plutus) is mandatory and sovereign. Engagement telemetry is opt-in. Personally identifiable information never leaves the device without the player's explicit, specific, revocable consent.

11. **Child-safety minimums only ratchet up.** This includes: no AI voice-acting of children; children's voices come from human performers with consent. Age-appropriateness enforcement on every scene. Parental consent flows for child contributors. Mentor safety rails (Article 17). These minimums increase over time; they never decrease.

12. **The Logos grounding of AI.** Generative AI inside Omens speaks from what has already proved itself across millennia. Mentors are RAG-grounded in approved translations. The AI's role is to counsel, teach, and generate *within* the canon — never to invent a new canon that bypasses it. For children, the mentor's voice is **curated** (Article 11 §11.9 Margin Notes); for adults, the mentor's voice may be live. For **sacred figures**, the voice is always attributed source text — not live, not curated-in-first-person (§11.5b).

13. **Sovereignty by construction, bounded by upstream.** User credentials never reach the LLM. The sealed envelope is the only mechanism for AI-to-tool invocation. Device-first; cloud opt-in. Upstream dependencies (Olympus-Grid as the identity + economy substrate) are bounded, explicit, and documented in Article 15 and Appendix A.

14. **The library remembers, subject to statutory rights.** Every player's library accumulates permanently except by the player's own deletion action, or by a statutory deletion request. Statutory deletion is honored within regulatory time limits; the Reader (or guardian) receives confirmation.

15. **Root-key rotation and Stewardship succession.** The root signing key is rotated on a documented schedule using the pre-committed-public-key protocol (Article 5 §5.6, Article 16 §16.5). A separate recovery key provides an offline, out-of-band rotation path; its public half is also burned into the shell binary. Stewardship has a named succession plan (Article 5 §5.6). Neither the root key nor the Stewardship is a single point of permanent failure.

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

A **mode** is a declarative bundle that plugs into the shell. Modes may be bundled with the app, downloaded from the Canon API (data-only), or authored by users (data-only).

The shell knows nothing about chess, ARPG, or text adventure specifics. Modes know nothing about identity, transport, or wallet specifics. They meet at a stable interface defined in Article 7.

### §2.2 The Library as home screen

The player's **Library Hub** is Omens's home screen. Every mode begins and ends in the Library.

### §2.3 The Reader as user profile

Defined fully in Article 3.

### §2.4 The Pantheon as system services

Defined fully in Article 4.

### §2.5 Shells and the social contract

Shells (🐚) are the OS-level credit. The 7% tithe is the OS-level social contract. Defined fully in Article 12.

### §2.6 The OS framing is architectural discipline, not external marketing

The "operating system" claim governs how Omens is *built*. It does not govern how Omens is *described* to Readers, parents, press, or the App Store.

To the architect: Omens has a kernel, mode plug-in interface, system services, a catalog, permissions, accessibility system calls, forward-compatibility guarantees.

To the Reader: Omens is a *library* of *books* and *modes*, accompanied by a *mentor*. The word "operating system" never appears in player-facing copy, App Store listings, marketing, or the game's own onboarding.

### §2.7 Discovery is Library

Omens does not have an algorithmic home feed. The Reader's own Library is the discovery surface. The Library is not an infinite scroll. It is not engagement-ranked. It does not surface "friends are playing" for child Readers. Kleos (Article 13) is the attribution model for royalty payouts; it is **not** a public ranking metric.

### Promises

- Omens is an operating system (architectural claim) whose apps are modes.
- External framing is *library, books, modes, mentor* — never "operating system."
- The Library Hub is the perpetual return point and the only discovery surface.
- No engagement-ranked feed. No infinite scroll. No child social presence. No kleos leaderboard.

---

## Article 3 — The Reader

The Reader is the player. Not *played by* the player — *is* the player. The Reader is the persistent identity across every book, every mode, every session, every year, subject to statutory rights (Immutable 7).

### §3.1 Identity

The Reader's canonical identity is the player's Olympus-Grid `Identity` record. A player has exactly one Reader. Readers are not forked, aliased, or shared between players. Deletion of a Reader is coextensive with the player's own account-deletion action or a valid statutory erasure request (right of erasure under GDPR / GDPR-K; parental deletion under COPPA; equivalent regimes in other jurisdictions). Partial deletion requested by statutory right is honored within regulatory time limits.

### §3.2 Age brackets — two thresholds, three brackets

Omens recognizes three Reader age-brackets, built on two distinct legal thresholds:

- **Consent age:** the age at which a player can give digital-service consent without a parent. US-COPPA sets this at 13; GDPR-K defaults to 16 (member states may lower to 13); other jurisdictions vary. A parental override on the account may raise the effective consent age above the statutory minimum.
- **Majority age:** the age at which a player has full legal agency. Typically 18 in the US and most jurisdictions.

The brackets:

**Child (below consent age).**
- The **adult holds the Olympus-Grid account.** The child is a local profile under that account.
- **Curated Margin Notes (Article 11 §11.9) are the primary mentor surface.** Drafted offline by the pantheon, reviewed by a person, signed. Child-safe, offline, source-grounded, zero per-turn cost.
- Live LLM mentor is **disabled by default.** It may be enabled only (a) via a BYOK local endpoint on a parent-supervised device, OR (b) with out-of-band per-session parental consent (Article 17 §17.3a).
- Chat, cloud memory sync, social presence are disabled.
- BYOK keys are held under the parent's account; providers' own age-of-use terms are binding.

**Teen (between consent age and majority).**
- May hold their own Olympus-Grid account.
- **Memory default-OFF, teen opt-in.** Parental-dashboard visibility is optional and two-sided opt-in; neither side imposes.
- **No chat at v2** — same as children. When chat ships (post-v2), teen chat is peer-only (teen-to-teen), friend-link-required, moderated. **Teen-to-adult direct chat outside household is forbidden** as a grooming surface.
- No library visits or cross-mode visibility at v2.
- LLM mentor is live with curated Margin Notes supplementing, subject to parental override.
- BYOK: a teen profile may use the **family's parent-held BYOK key** under a parent-signed per-family attestation. The teen does not hold the key; the parent does. Provider age-of-use terms are binding.

**Adult (at or above majority).**
- Holds their own Olympus-Grid account.
- Memory default-on, revocable (Article 4 §4.6).
- Chat, social presence, library visits enabled — subject to Article 8 §8.4 (v2 ships no chat/presence surface regardless).
- LLM mentor is live with curated Margin Notes supplementing.
- BYOK available; Sovereign AI settings available.

Royalty payouts to minors are deferred entirely (Article 13 §13.5); whether accrued-but-unpaid royalty is itself a legal obligation is counsel-open (Appendix B.K).

### §3.3 Visual (the wardrobe)

The Reader's *appearance* is a Reader model. Models are wardrobe, not identity. No Reader model carries ethnic labels in the UI; cultural inspiration is documentation only.

### §3.4 Entering a book — possession and accompaniment

The Reader enters a book through a portal in the Library. Two architectural patterns, deliberately distinguished:

**Possession (secular heroes).** For secular literature, the Reader's consciousness jumps into the hero's body for the duration of the scene. Odysseus in the Odyssey. Aeneas in the Aeneid. Arthur in the Arthurian cycle. Dante-the-Pilgrim in the Commedia. On return to the Library, the Reader is themselves again.

**Accompaniment (sacred figures).** For religious or scripturally sacred figures from an enumerated-tradition canon (§11.5b), the Reader does **not** possess the figure. The Reader is a disciple, companion, or witness. Specific accompaniment arrangements per book require a tradition-expert Scholar (Article 5 §5.4) and are per-book catalog decisions, not Constitution decisions.

*Illustrative examples, pending tradition-expert Scholar review*: in the Bhagavad Gita the Reader may accompany as Arjuna, with Krishna as teacher; in the Gospel of Matthew the Reader may accompany as a disciple with Christ as teacher; in the Ramayana the Reader may accompany in a companion role (Hanuman, Sita, Lakshmana, etc., per Scholar judgment). These are examples of the pattern; which specific companion role applies to each sacred book is a Scholar judgment, not a Constitution assignment.

Both patterns preserve identity: anything the Reader *collects* belongs to the Reader, not to the hero or figure (Article 11 §11.5).

### §3.5 The satchel

The Reader has a satchel — a persistent per-Reader inventory of `ItemInstance` objects. Cross-mode and cross-book, subject to the fidelity rule in Article 11 §11.5a (a foreign trophy may add visuals or unlock side-scenes; it may not rewrite canonical events).

### §3.6 The library

The Library Hub is the Reader's accumulating self-image. Accumulation is permanent subject to statutory rights (Immutable 14).

### §3.7 The chosen cause

Every Reader has a chosen cause from the Cosmic 7. The Reader's cause *votes the direction* of the developer's 7% pledge (Article 12 §12.2) — **one Reader, one vote, among paying accounts**. Votes are equally weighted, not weighted by dollars paid. Free-tier-only accounts do not vote (anti-stuffing). For child profiles under a paying adult account, the adult account's vote represents the household; the child's chosen cause displays in their Library and in receipts to the parent but does not independently aggregate to the pledge direction. Teens on their own paying accounts vote independently.

### §3.8 The Reader is portable

State is portable via Olympus-Grid sync. Local-first is the default; cloud sync is opt-in (parent-gated for children; teen opt-in).

### Promises

- One Reader per player, subject to statutory rights.
- Three age brackets built on two thresholds: consent age (child/below) and majority (adult/at-or-above); teen is the span between.
- **A child is any Reader below consent age**; the term "child" throughout the Constitution means below consent age, not strictly "under 13."
- **The child's primary mentor surface is curated Margin Notes, not a live LLM.**
- **Teen memory is default-OFF with opt-in**; no teen chat at v2; no teen-to-adult-outside-household chat ever.
- **BYOK is held under the parent's account; a teen may use the family key under parent attestation; minors never hold keys.**
- The Reader *possesses* secular heroes; *accompanies* sacred figures from enumerated traditions. Specific accompaniment roles per book are Scholar judgments.
- **One Reader, one vote on the cause direction, among paying accounts.** Free-tier-only accounts do not vote; child profiles under a paying adult account are represented by the adult's vote.

---

## Article 4 — The Pantheon

The pantheon are Omens's system services. Each god is an **achievable large-language-model with tools**.

### §4.1 The gods and their roles

| God | Role (mythological) | Role (system service) |
|---|---|---|
| **Athena** | Strategy, wisdom, counsel | The mentor. For children, Athena's voice is delivered via **curated Margin Notes** (Article 11 §11.9); for adults and teens, live LLM mentor is additionally available. |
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

Each god has a cryptographically signed persona manifest, a voice register documented in natural language, and a capability scope. The Steward owns persona manifests for canonical gods.

### §4.3 Pantheon-bounding — rule, not roster

Each book declares which god(s) manifest in it via `content/books/<slug>/book.json`'s `mentor` field. The Constitution carries the rule; specific names and scene-level mentor assignments are per-book, in the catalog, Scholar-reviewed — including, for enumerated-tradition books (§11.5b), consultation with a tradition-expert Scholar (Article 5 §5.4).

**Rule A — In-book mentor identity.** The in-book mentor is a figure *within* the book's own narrative, not the author of the book. Where an author also appears as a guide in a different work (Virgil in Dante), that guide role lives in the other work's `book.json`, not in the author's own work's `book.json`.

**Rule B — Cross-pantheon deity equivalence.** A deity who manifests under multiple names across pantheons (Athena / Minerva; Hermes / Mercury; Aphrodite / Venus) is the same deity in different language. Cross-pantheon *authorship* inside a single book's narrative is an authorship error; cross-pantheon *identity* is not.

**Rule C — Sacred figures from enumerated traditions are accompanied, not possessed.** See Article 3 §3.4 and Article 11 §11.5b. Which traditions are "enumerated" is the Steward's call under §11.5b.

**Rule D — Authored speech boundaries.** See Article 11 §11.5b. A sacred figure from an enumerated tradition speaks only attributed source text. Mentors outside the enumerated traditions — mortal guides within a narrative (Virgil in Dante; Merlin in the Arthurian cycle) and divine characters from non-enumerated pantheons (the Olympian gods as characters in Homer or Virgil; Odin in the Edda) — may have authored margin-note voice in their register, subject to Scholar review.

**Rule E — Adversarial figures are not mentors.** A character whose narrative role is opposition (Juno in the Aeneid; Loki in the Edda where he is trickster-adversary; Set in the Egyptian cycles) is not categorized as a mentor merely because they appear prominently. Mentor and antagonist are distinct roles.

The exception is the meta-game: in the Library Hub the player encounters many gods from many books. The accumulation is polytheistic; each individual book stays sealed.

### §4.4 How a mode reaches a god

Through the Agent Bridge (Article 9). For child profiles, mentor-surfacing routes to the curated Margin Notes (Article 11 §11.9) rather than the live LLM. Margin Notes are served through CanonCatalog as content, not through AgentBridge (Article 9 §9.2).

### §4.5 RAG grounding

Every god is RAG-grounded in a corpus. Gods do not freestyle source text (Immutable 4). Sacred figures from enumerated traditions do not have live-generated voice at all (§11.5b).

### §4.6 The pantheon knows the player — curated form and live form

**Curated form (default for children, available to all).** Margin Notes authored by the Mentor Steward track (Article 5 §5.3) reference the Reader's library, satchel, chosen cause, and progress. The god's voice is present; the recognition is authored.

**Live form (adult, teen with opt-in, consented).** Mnemosyne-backed LLM conversation where the god remembers prior exchanges.

Consent discipline:

- **Default-on for adults.**
- **Teen:** default-OFF; teen opt-in; parental visibility optional and two-sided opt-in.
- **Child:** curated form only by default. Live form via Article 17 §17.3a only.

Sacred figures from enumerated traditions do not participate in live memory-backed recognition; they speak attributed source text only.

### Promises

- The pantheon list in §4.1 is extensible; the gods named are canonical.
- Each god's persona is versioned, signed, and change-logged.
- **Pantheon-bounding is a rule, not a roster.** Specific mentor assignments per book live in the catalog, Scholar-reviewed per book.
- Sacred figures from enumerated traditions speak only attributed source text.
- Child default mentor surface is curated Margin Notes.
- Teen memory is default-off; adult memory is default-on.
- Asclepius never continues a distress thread.

---

## Article 5 — The Steward and the Guild

### §5.1 The Steward

The Steward is the final authority on: the manifesto, the constitution itself, the immutables (post-ratification), the canon catalog, the sacred-tradition enumeration (§11.5b), the charity selection, the engine choice, any change that crosses two or more articles.

The Steward is initially G. W. Homer (@alchemisthomer). Succession is addressed in §5.6.

### §5.2 Maintainers

Maintainers own subsystems with merge authority on their subsystem's PRs with reviewer sign-off.

### §5.3 The Guild of Scribes

Eight tracks per [`THE_GUILD.md`](THE_GUILD.md): Engineer, Scribe, Artist, Composer/Sound/Voice, Translator/Scholar, Charity Steward, Mentor (Agent Maintainer), Mode Maker.

### §5.4 Scholars — present reality and target state

**Target state.** Scholars are credentialed reviewers for source-text decisions, mentor assignments per book, cross-book trophy fidelity, authored-speech boundaries, and translation approvals. A Scholar's sign-off is required for any PR modifying `assets/source_texts/MANIFEST.md`, mentor rosters in `book.json`, or curated Margin Notes.

**For enumerated-tradition canon** (any book from a tradition listed in §11.5b), a tradition-expert Scholar is required — a Christian scholar for Christian canon, a Hindu scholar for Hindu canon, and so forth. The Steward does not unilaterally adjudicate what another people's tradition permits.

**Present reality (2026-12-03).** No Scholars yet exist as a track. Until Scholars join the Guild, **the Steward is the reviewer**. The Steward acknowledges that this is a stop-gap and that Scholar-reviewed content supersedes Steward-reviewed content when Scholars are seated. Content authored under Steward-as-reviewer carries a provenance marker that enables later Scholar review and revision.

Enumerated-tradition canon is not attempted until the relevant tradition-expert Scholar is identified, consulted, and signed on.

### §5.5 Charity selection

Charities receiving the quarterly pledge are selected by Olympus-Foundation off-platform. Each selected charity requires 501(c)(3) (or international equivalent) verification, a child-safety attestation, and a mission-alignment review. The charity list is published with the quarterly audit (Article 12 §12.2). Because the pledge is a developer-to-charity payment (not in-app donation routing), Apple's in-app charity-approval process does not apply.

### §5.6 Succession and root-key rotation

Both are load-bearing per Immutable 15. Both must have documented plans before ratification.

**Named successor.** The Steward nominates one or more named successors in a sealed amendment.

**Activation triggers.** (a) The Steward's death. (b) A Steward-signed announcement of departure. (c) **Six months** of unexplained silence across commits, issues, and two independent communication channels, combined with corroborating requests from (i) at least two Guild maintainers if quorum exists, OR (ii) the Steward's named legal-estate designee if no maintainer quorum exists. (d) A court-ordered succession.

**Quorum-adaptive emergency authority.**

- *If maintainer quorum exists:* Guild maintainers (minimum five, including at least one Scholar and one Charity Steward) may elect an interim Steward by two-thirds vote.
- *If maintainer quorum does not exist* (as is the case at v0.3.2 — a solo Steward project): the Steward's named **legal-estate designee** (named in a sealed amendment) assumes authority and appoints an interim Steward or convenes a successor.

**Interim Steward authority is bounded.** Interim Steward can preserve immutables and continue normal operations. The interim Steward cannot ratify the Constitution (Article 23 §23.3), and cannot pass amendments to an already-ratified Constitution.

**Root signing key rotation — pre-committed public-key protocol.** The root Ed25519 signing key is rotated at least every 36 months.

1. **Generate** the next keypair offline, before any rotation signal.
2. **Publish** the next keypair's **public key** (or a hash of it) in the Provenance service, signed by the current root.
3. **Hold** the next keypair's **private half offline**, in a location separate from the current root's private key. A private key is never revealed; only the public key is published, and the private key proves itself by signing.
4. **At rotation:**
   - Publish the full next public key (if only the hash was previously published).
   - Sign a rotation attestation with the new private key, proving possession.
   - The outgoing root signs the transition attestation.
   - Subordinate Guild and Scholar keys counter-sign.

**Offline recovery key.** A separate air-gapped recovery key, geographically separated from any device the Steward uses day-to-day, provides an out-of-band path to rotate out a compromised chain. **The recovery key's public half is burned into the shell binary alongside the root key's public half**, so a client can verify a rotation signed by the recovery key even if the current root is compromised. The recovery key's private half is held by the Steward; a signed designation of custody is part of the sealed succession amendment.

**Emergency rotation protocol.** Within 48 hours of detected compromise, the outgoing root (or the recovery key, if the root is compromised) signs a rotation attestation; subordinate keys counter-sign; Provenance publishes.

**Open: the sealed amendment.** The specific named successors, legal-estate designee, cryptographic succession protocol, and recovery-key custody arrangement are the content of a Steward-authored sealed amendment to be lodged before ratification. See Appendix B.G.

### Promises

- The Steward is the final authority on amendments, immutables, canon, sacred-tradition enumeration, charity, and engine.
- Scholars gate source-text additions and mentor rosters; **until Scholars exist, the Steward is the reviewer, acknowledged as stop-gap**.
- Enumerated-tradition canon requires a tradition-expert Scholar; not attempted without one.
- **Root-key rotation uses a pre-committed public-key protocol; private keys are never revealed.**
- **The recovery key's public half is burned into the shell binary**, enabling client-side verification of recovery-key-signed rotations.

---

# PART II — ARCHITECTURE

## Article 6 — The Shell Kernel

The shell is Omens's kernel.

### §6.1 The service list (proposed)

The shell kernel provides, at minimum, the following services. This list is *proposed* in v0.3.2; the actual kernel surface is validated by building two unlike modes (§6.5). Post-ratification, the list is binding per §6.4.

| Service | Role | Minimum contract |
|---|---|---|
| **AuthSession** | Identity + JWT auto-refresh | Fresh access token or null; single-flight refresh. |
| **IdentityNodes** | Identity store selection | Enumerates identity stores. |
| **ClusterRegistry** | Realm selection | Enumerates clusters, provides selection, rehydrates session against any cluster the identity authorizes. |
| **Transport** | Sealed messaging primitive — interface only at v2 | Pluggable backend. No v2 shipping surface until a mode demands it (Article 8 §8.4). |
| **AgentBridge** | Reach any god from any mode | Persona-aware; OG-routed or direct-BYOK; child routing discipline. **Margin Notes are NOT served through AgentBridge** (Article 9 §9.2). |
| **CanonCatalog** | Universe/Book/Chapter/Scene/Margin-Notes registry | Local-first with Canon API hydration. |
| **CutscenePlayer** | Out-of-engine content injection | Video (AVPlayer), comic, Ren'Py-style dialogue, skeletal 2D animation. |
| **Wallet** | Shell balance + billable-event ledger | Shell balance from Plutus. The developer's quarterly 7% pledge (Article 12 §12.2) is a separate off-platform ledger. |
| **LibraryHub** | Home screen + persistent state visualization | |
| **Provenance** | Signing and verification | Verifies mode, book, scene, asset, and Margin-Notes signatures. |
| **Mentor** | Current-mentor context | Resolves which god is the active mentor for the current scene. |
| **Save** | Persistent state | Local-first, schema-versioned; cloud sync opt-in (parent-gated for children; teen opt-in). |
| **I18n** | Localization | UI strings per language; source-text quotes never translated by this service. |
| **Accessibility** | Font scale, dyslexia font, screen reader, color-blind palette, reading-level adaptation | Mode HUDs respect accessibility settings. |
| **EventBus** | Cross-service pub/sub | In-process. |
| **Log** | Structured logging | JSON Lines on disk; opt-in streaming. |
| **RngService** | Deterministic randomness | Named streams, seeded per session; replay-safe. |
| **InputBindings** | Input abstraction | Action-name → physical input. |
| **ChildSafety** | Below-consent-age posture enforcement | Enforces §3.2 architecture; gates cloud calls, chat, memory sync, live-mentor routing. |

### §6.2 Service guarantees

Presence; contract stability; thread safety per documented contract; observability; child-safety deference.

### §6.3 Service boundaries

The shell kernel is the only layer that may hold credentials, open network connections, write persistent save, render cutscenes, or route billable-event accounting.

### §6.4 Shell versioning and kernel-surface stability

Before ratification: kernel services may be added, removed, or reshaped. After ratification: additions via minor amendment; removals via major amendment with Steward sign-off and documented migration path.

### §6.5 Validation gate

The §6.1 kernel is *proposed*. Its ratification-level form is derived by building two unlike modes and extracting what they share.

### Promises

- The services in §6.1 are the *proposed* kernel surface.
- Before ratification, provisional and revisable.
- After ratification, additions amendable, removals major.
- Margin Notes are served by CanonCatalog as content, not by AgentBridge.
- Child-safety posture is a kernel service; no mode or service can bypass it for child profiles.

---

## Article 7 — The Mode System

A mode is an app that runs on the Omens shell.

### §7.1 Mode categories

| Category | Shape | Examples |
|---|---|---|
| **Reader** | Paginated text with interactive margin notes | First-mode candidate (name pending Steward decision per Appendix B.H) |
| **Dialogic** | Choice-driven narrative | Text adventure, interactive fiction |
| **Turn-based** | Discrete moves | Chess, Go, D&D-style card RPG |
| **Real-time 3D** | Continuous simulation in 3D space | ARPG, flight sim, platformer |
| **Tutor** | Structured learning sequence | Greek lessons, memorization games |
| **Social** | Multiplayer | Gated per Article 14 and Article 17 |
| **Creative** | Authoring environments | Scene builder, world builder |
| **Mixed** | Combines categories | — |

### §7.2 Mode manifest schema

Every mode ships with a `manifest.json` declaring: mode_id, display_name, category, version, minimum_shell_version, entry_scene, control_scheme, camera, hud, services_required, services_optional, mentor_mode, content_source, multiplayer, age_minimum, age_maximum, signing.

### §7.3 Mode bundle layout

A mode is a directory under `content/modes/<mode_id>/` with manifest.json, scenes, scripts (only for modes shipped in the .ipa binary; see §7.8), assets, content, README.

### §7.4 Loading contract

Shell resolves mode by id → verifies signature → loads bundle → validates manifest → checks services → checks age (ChildSafety) → transitions to entry scene with ModeContext → mode runs → mode exit returns to Library Hub.

### §7.5 Shell → mode interface

The mode receives a `ModeContext` at entry.

### §7.6 Mode → shell interface

Modes publish events on the shared `EventBus`.

### §7.7 Multiplayer declaration

Every mode manifest declares its MP shape. Even solo modes declare `"shape": "solo"` with a one-sentence note explaining why not MP.

### §7.8 Mode code: bundled vs downloaded

iOS does not allow runtime loading of executable code.

**Modes shipped physically in the .ipa binary** retain full engine access — compiled code + GDScript. They are part of the app.

**Downloaded modes are data-only, regardless of signer.** All runtime-loaded content is Resource composition, behavior trees, declarative event sequences, and configuration — never user-shipped or dynamically-shipped code.

Path C (data-only) is **forever** for anything not physically in the .ipa.

### §7.9 Mode distribution

- **Bundled** — ships with the .ipa. Canonical only at v2. Full engine access per §7.8.
- **Canonical downloadable** — fetched from Canon API. Signed by Steward. Data-only.
- **Guild-approved user-authored** — fetched from Canon API. Signed by Guild maintainer, Steward counter-signed. Data-only. Post-v2.x.

### §7.10 Mode signing

Every mode bundle carries an Ed25519 signature.

### Promises

- Modes are declarative bundles with a schema-validated manifest.
- **Only modes physically shipped in the .ipa have compiled-code access.** Everything downloaded is data-only.
- Every mode is signed.

---

## Article 8 — The Transport Primitive

Multiplayer is a day-one shell **interface** commitment, not a day-one shell *shipping* commitment.

### §8.1 The base transport (interface)

The base transport is defined as a **cosmos-logos-sealed WebSocket** connecting the client to the current cluster (or peer).

### §8.2 Pluggable backends (interface)

`ITransport` is backend-agnostic. Four backends specified. All four are **deferred for v2 shipping** per §8.4.

| Backend | Use case | Discovery |
|---|---|---|
| **LoopbackTransport** | Same-device demo, testing. | Direct in-process. |
| **CloudTransport** | Standard online play. | Via ClusterRegistry. |
| **LANTransport** | Local-network play. | mDNS. |
| **OffgridTransport** | Offgrid appliance. | mDNS / Tailscale. |

### §8.3 Channel structure

Messages route through named channels.

### §8.4 v2 shipping surface: none

v2's canonical modes are single-player. The full MP surface — presence, chat, library visits, cross-mode visibility, and even Loopback — is **deferred**. The Transport interface is reserved so modes can declare MP shapes in manifests without retrofit; **no Transport implementation ships at v2 until a mode demands it**.

### §8.5 Stateless cluster rehydration

Clusters are stateless with respect to the Reader's session state when Transport is eventually shipped.

### §8.6 Sealing

Every message body on an active Transport is sealed via cosmos-logos v2.

### Promises

- Transport is a day-one *interface* commitment.
- **No Transport implementation ships at v2.**
- Transport is pluggable; four backends specified.

---

## Article 9 — The Agent Bridge

The pantheon is reachable from every mode through one interface for **live** interaction. Curated Margin Notes are not served through this interface — they are canonical content, served through CanonCatalog.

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

- **OlympusGridAgentClient** — routes via Ares → Hermes → god service. Sealed cosmos-logos envelope. Available to adult and teen.
- **DirectProviderAgentClient** — calls the provider directly using the user's BYOK (or family-held parent key for teens).

**Curated Margin Notes is not an AgentBridge backend.** Notes are content served by CanonCatalog (Article 11 §11.9).

**Child profiles do not use the live routes by default.** They may use them only via (a) a BYOK local endpoint under parent supervision, OR (b) per-session out-of-band parental consent (Article 17 §17.3a).

**Minors never hold BYOK keys.** Parents hold keys; teens use the family's parent-held key under parent-signed per-family attestation.

**Sacred figures from enumerated traditions are not accessible through AgentBridge as live agents.** They speak only attributed source text, served via CanonCatalog.

### §9.3 The Mnemosyne contract (memory)

- **OG-routed:** mentor conversations persisted to Mnemosyne, subject to Article 4 §4.6 consent discipline.
- **Direct-BYOK:** local-only unless the Reader opts in to OG sync.
- **Child profiles:** cloud memory sync is disabled.

### §9.4 Persona envelope

The god's persona travels with every request; system prompt injected by the shell at the boundary.

### §9.5 Provenance

Every live agent response carries a provenance block: god_id, provider name, byok_used, location_class, turn_correlation_id, turn_duration_ms, tokens_in, tokens_out. Model names are not surfaced to Readers.

### §9.6 Cost accounting

OG-routed per-turn inference costs are accounted against infrastructure. **The tithe is on transactions only, not per-turn** (Article 12).

### §9.7 Local LLM support

A direct-BYOK endpoint may point at `http://localhost:11434` or a Tailscale-reachable home server. iOS 26+ on-device LLMs (when available) count here.

### §9.8 Privacy of AI interactions

- Raw BYOK key never logged.
- Message bodies to AI providers not telemetered to Omens.
- Mentor conversations persisted to Mnemosyne are encrypted at rest per-Reader.
- For child live calls (if enabled via §17.3a), Apple Guideline 5.1.2(i)-level consent disclosure is surfaced on every cloud call.

### Promises

- Every god reachable through one interface for live interaction.
- **Curated Margin Notes are content, served by CanonCatalog, not by AgentBridge.**
- Child default has no live routing.
- Sacred figures from enumerated traditions are not live agents.
- Minors cannot hold BYOK keys.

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

### §10.4 Hook recipes

Cutscenes amplify the mentor behaviors that are the actual durable hooks: the brand hook; the mentor-knows-your-name; the satchel opens; the first trophy; the pledge quarterly report.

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

The canon is the content trunk. Universe → Book → Chapter → Scene, with **Margin Notes** as a new first-class canon content type.

### §11.1 The four-plus-one levels

- **Universe** — a canonical narrative world hosting one or more books.
- **Book** — one published work within a universe.
- **Chapter** — a playable region.
- **Scene** — the playable leaf.
- **Margin Notes** — authored, Scholar-reviewed, Steward-signed commentary keyed to passage/scene semantic units. The mentor's authored voice. Primary mentor surface for child profiles.

### §11.2 Source-text fidelity (Immutable 4)

Every quoted line comes from an approved public-domain translation. No LLM freestyles source text under attribution.

### §11.3 Approved translations and the passage-anchor map

The canonical list is maintained in `assets/source_texts/MANIFEST.md`. Additions require Scholar review (Steward-as-reviewer in the present).

**Passage anchoring, not line anchoring.** Margin Notes anchor to **passage/scene semantic units** (named beats within a chapter — e.g., `odyssey-9-cyclops-cave-entrance`, `odyssey-9-naming-nobody`, `odyssey-9-the-blinding`), not to line numbers. Each approved translation maps its text locations to the shared beat index.

Line-level anchoring is used only where the specific approved translation carries a documented line-number mapping to the source. Omens does not assume any approved translation preserves source-language numbering; the passage-anchor index is the primary mechanism.

**Public-domain translations for the bundled canon** (Hard Rule 10 and Immutable 6 forbid referencing translations in copyright): **Pope** (1715–20 Iliad / 1726 Odyssey), **Butler** (1898–1900), **Chapman** (1598–1616), **Cowper** (1791), **Butcher & Lang** (1879). Pope is the project's named canonical translation; others are available where translator voice matters. Wilson, Fagles, Lattimore, Mandelbaum, Fitzgerald are all in copyright and cannot be referenced from a scene until licensed.

The passage-anchor map is real labor. Build the first chapter's beat index manually; defer any formal per-translation line-map until a translation needs it.

### §11.4 Age-rating

Every scene declares `minimum_age`. The shell's `CanonCatalog` filters by Reader age.

### §11.5 Cross-book pollination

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

The Trojan Torch is an authored item that belongs to the Omens Aeneid chapter — not to Virgil's source text.

### §11.5a Fidelity rule for foreign trophies — lenses and side-doors

When a trophy from Book A is brought into a scene from Book B:

**A foreign trophy MAY:**
- Add a visual.
- Offer an **optional interaction** marked as alternate / side-path.
- Unlock a **side-scene** not in the authored main spine of Book B.
- Change a Reader's reflection or dialogue options.

**A foreign trophy MAY NOT:**
- Replace or short-circuit a canonical event.
- Modify a quoted source-text line.

**Pantheon-bounding does not apply to trophies**; Excalibur in the Cyclops cave is the intended mechanic. Trophies are objects the Reader carries; pantheon-bounding governs gods and dialogue, not objects.

### §11.5b Fidelity rule for sacred figures — enumerated traditions

A **sacred figure** is a religiously venerated person or deity from a tradition the Constitution has enumerated below.

**Enumerated traditions (v0.3.2 default):**

- Christianity
- Islam
- Judaism
- Hinduism
- Buddhism
- Sikhism
- Jainism
- Zoroastrianism
- Baháʼí Faith
- Shinto
- Taoism
- Indigenous traditions (per community request and consultation)

**Not in the default enumeration:** Classical Greek/Roman religion, Norse religion, Egyptian religion, Mesopotamian religion, Celtic religion, and other predominantly literary pantheons. These are treated as literary; their gods and figures are canonical characters, mortal or divine, within their works. Modern revival movements (Hellenic polytheism, Ásatrú, Kemetism, Druidry, etc.) may petition for inclusion; the Steward decides.

Additions and removals from the enumeration are Steward decisions.

**The rule — for figures from enumerated traditions only:**

- **Speaks only attributed source text.** No live-generated voice. No authored margin-notes-in-the-figure's-first-person. If a source text has Christ saying "Blessed are the poor in spirit," that is what the figure says; Omens does not generate new first-person speech.
- **Depicted only as its tradition permits.** Depiction varies by tradition. Christian iconography and Hindu iconography differ in what is permitted; Islamic and some Buddhist traditions forbid certain depictions in any form. Specific depiction decisions per sacred-tradition book require a tradition-expert Scholar consultant (Article 5 §5.4).
- **Accompanied, not possessed** (Article 3 §3.4). The Reader walks with the figure; the Reader does not become the figure.

Enumerated-tradition canon is not attempted without the relevant tradition-expert Scholar seated.

Figures from non-enumerated traditions (Olympian gods, Norse gods, etc.) are canonical characters in their works and are subject to Article 4 §4.3 Rules A–E. They may be mentor-figures, antagonists, or participants per their source texts; mortal mentors in those works (Virgil in Dante; Merlin in Malory; the Sibyl in the Aeneid; etc.) may have authored margin-note voice; the Olympian gods as characters may have authored voice within their canonical roles.

### §11.6 Mentors inside books — rule, not roster

Per Article 4 §4.3: the in-book mentor is a figure within the narrative. **Specific mentor assignments per book are in `content/books/<slug>/book.json` and `content/books/<slug>/chapters/*.json`, Scholar-reviewed per book.** The Constitution does not enumerate them.

### §11.7 Canonical vs user-authored

Canonical books are authored by the Steward and Scholar-reviewed. User-authored books are data-only (Article 7 §7.8), go through Guild review before entering the canon.

### §11.8 The muse pipeline

```
Scene selected → Mnemosyne (StoryManifest) → Atlas (3D world) → Apollo (soundtrack + narration) → Athena / book-mentor present → player walks the world
```

For child profiles reading a Reader-category mode, the pipeline resolves mentor presence via curated Margin Notes rather than live inference.

### §11.9 Margin Notes — authored mentor voice

Margin Notes are **drafted offline by the pantheon, reviewed by a person, signed**. Primary mentor surface for child profiles (Article 3 §3.2); universally-available complement for teens and adults.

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
      "passage_anchor": "odyssey-9-naming-nobody",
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

**Passage anchoring, not line anchoring.** Notes anchor to named semantic beats within a chapter. Each approved translation maps its text locations to the shared beat index (§11.3).

**Served by CanonCatalog, not by AgentBridge.** Notes are content, not a live agent.

**Authoring process.**

1. **Pantheon drafts:** a Mentor Steward uses an LLM to draft candidate notes for a passage.
2. **A person reviews:** the reviewer (the Steward in the present-reality state of §5.4; a Scholar in the target state) reads the draft against the passage, edits for voice register, source fidelity, age-appropriateness, and the Reader-state triggers.
3. **Signing:** the reviewed note is signed by the Steward (or a Scholar + Steward counter-signature in the target state).

**Trigger conditions.** Notes activate on passage anchor (primary) and optionally on Reader-state conditions.

**Fidelity.**
- Notes never quote source-text they haven't retrieved from an approved translation.
- Notes are in a mortal mentor's voice register OR a non-enumerated-tradition god's voice register (never in a sacred figure's first person; §11.5b).

**Age-gating.** Each note has its own `age_minimum`.

**Economics.** Zero per-turn inference cost. Mentor Stewards who draft notes receive attribution per Article 13.

### §11.10 Canonical scene short-circuit

A scene may declare `canonical_scene_path` pointing at a hand-authored Godot `.tscn`. When set, the muse pipeline is bypassed.

### Promises

- The four-plus-one hierarchy is permanent.
- Source-text fidelity is Immutable 4.
- Cross-book pollination is bounded by §11.5a (lenses and side-doors); pantheon-bounding does NOT apply to trophies.
- **Sacred figures from the enumerated traditions in §11.5b speak only attributed source text, depicted only as tradition permits.**
- Non-enumerated-tradition figures (Olympians, Norse, Egyptian, etc.) are literary and subject to Rules A–E of §4.3.
- Mentor rosters live in the per-book catalog files, Scholar-reviewed.
- **Margin Notes are authored offline, person-reviewed, signed; served as content via CanonCatalog; anchored to passage semantic units.**
- Approved translations are public-domain only (Hard Rule 10).

---

# PART III — ECONOMY & SOCIAL CONTRACT

## Article 12 — Shells, Tithe, and Plutus

Shells (🐚) are the OS-level credit. Seven percent of every real-money transaction is a developer pledge to a cause Readers directed.

### §12.1 Shells

Shells are the in-game currency. Earned through signup grant, subscription tier monthly refill, promo codes, chapter completion bonuses, deterministic play rewards, and user-authored mode payouts (post-v3.x Guild-approved tier). No randomized paid-currency drops (Immutable 9).

### §12.2 The tithe — as a quarterly pledge

The tithe is structured as a developer pledge, not an in-app donation route. The reading of Apple Guideline 3.2.2(iv) is that developer pledges from own-revenue to contracted charities do not fall under the "fundraising-within-the-app" prohibition that Guideline constrains; **this is the reading pending counsel confirmation and App Review experience** (Appendix B.F).

**The architecture:**

- **Pledge, not routing.** The developer entity (Olympus-Foundation; entity structure LLC-vs-501(c)(3) open per Appendix B.B) pledges 7% of gross receipts from Omens-produced revenue, paid quarterly from the entity's own funds to contracted charities. The pledge amount is a single multiplication: quarterly gross receipts × 7%.
- **Reader's cause is a vote — one Reader, one vote, among paying accounts.** The Reader's chosen cause from the Cosmic 7 votes the direction of the aggregate pledge across all Readers; votes are **equally weighted per Reader**, not weighted by dollars paid. To close the stuffing door that pure free-tier equality would open: **the vote is counted only for Readers whose Olympus-Grid account has completed at least one real-money transaction** (subscription or unlock) with the developer. Free-tier-only accounts do not vote. For child profiles under a paying adult account, the adult account's vote represents the household — children choose a cause for their own in-game display (Library; receipts to the parent), but their cause does not independently aggregate to the pledge direction. Teens on their own paying accounts vote with their own cause.
- **Not a user-to-charity transfer inside the app.** The Reader buys a subscription or unlock from the developer; the developer, from its own income, makes a charitable contribution directed by the aggregate cause-vote.
- **Published audit.** The pledge ledger is published quarterly: aggregate cause splits, specific charity names, dollar amounts, cryptographic signature. The audit is the public commitment.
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

Each cause maps to one or more verified charities that the developer contracts with off-platform (Article 5 §5.5).

### §12.4 BYOK and the tithe

BYOK does not change the tithe base. The tithe is on real-money transactions with the developer entity.

### §12.5 Subscription tiers — structure, prices derived

Monthly tiers are sea-themed brackets; specific prices are derived from inference-cost economics (Appendix B.J) and published once modeled:

- **Free** — signup grant only.
- **Beachcomber** — entry tier.
- **Tide** — mid tier.
- **Reef** — upper tier.
- **Abyss** — top tier; capped at a fair-use multiplier of Reef.

v0.3.2 does not specify dollar prices. The tier naming is brand-canonical.

### §12.6 Plutus is the wallet of record

- Shell balance is server-authoritative.
- Billable events emit to Plutus.
- The client gates spend on cached quota; the server enforces on debit.

### §12.7 Receipts — reflecting the pledge, not per-transaction routing

Every purchase surfaces a receipt showing the shape of the split, without specific dollar amounts (per Appendix B.J). Apple-commission disclosure in the receipt body is **pending Apple App Review posture** (Appendix B.P) and omitted until confirmed.

**No "your $X went to Education" language.** The Reader's purchase is a transaction with the developer; the subsequent charitable contribution is the developer's act, directed by the aggregate cause-vote. Receipts show:

```
Beachcomber subscription (your purchase)

The developer entity pledges 7% of gross receipts quarterly to
Cosmic 7 charities. Your cause — Education — is one vote in the
aggregate direction. One paying Reader, one vote. The full
quarterly audit is at the URL published in Settings.
```

Receipts are stored permanently per-Reader and queryable from Settings → Wallet → History.

### Promises

- Shells are the OS credit; no randomized paid rewards.
- The 7% tithe is a developer pledge, paid quarterly from Olympus-Foundation's own funds — one multiplication against quarterly gross receipts.
- The 3.2.2(iv) framing is the reading pending counsel and App Review.
- **Cause-votes are equally weighted per Reader — one Reader, one vote, among paying accounts.** Not weighted by dollars paid. Free-tier-only accounts do not vote (anti-stuffing). Child profiles under a paying adult account are represented by the adult's vote; children's cause choices display in-game but do not independently aggregate.
- Tithe is on transactions only; the pledge is one quarterly multiplication.
- Subscription tier names are brand-canonical; prices derive from inference-cost economics.
- Receipts omit specific dollar amounts and defer the Apple-commission line pending App Review posture.
- No per-transaction display math; `TitheMath` from v1 is retired entirely (Article 21 §21.4).

---

## Article 13 — Kleos

Kleos is the attribution model for the creator economy — not a public ranking.

### §13.1 The creator pool

Every real-money transaction splits, after platform tax and after the tithe pledge is accrued:

- **7% charity pledge** (accrued by developer for quarterly payment)
- **Platform tax** (Apple 15-30%, Google 15-30%)
- **Creator royalty pool** (benchmark reference: Fortnite's 40%; Omens's specific share is derived from the full economic model, not asserted)
- **Remainder to Olympus-Grid infrastructure**

### §13.2 Contributor tracks

Each of the eight Guild tiers is eligible for the creator pool.

### §13.3 Attribution

Every play session is decomposed into attribution events. Each event points back to one or more contributors via the content file's `credits[]` field. **Margin Notes authorship** is an attribution event category.

### §13.4 Royalty computation

Monthly, Plutus processes the attribution ledger. Payouts trigger at threshold.

### §13.5 Kid-contributor protections — payment deferred, accrual open

Contributors below consent age require parent co-sign on first contribution. **Royalty payout to minors is deferred entirely** at v2. **Whether accrued-but-unpaid royalty is itself a legal obligation requires counsel review** (Appendix B.K).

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

### §14.1 The commitment

Every mode manifest declares its multiplayer shape. Even solo modes declare `"shape": "solo"` with a one-sentence note explaining why not MP.

### §14.2 The v2 shipping surface: none

Per Article 8 §8.4, no Transport implementation ships at v2. When a future mode requires MP, the implementation(s) ship with that mode.

### §14.3 Mode-level replication contracts

When a mode that requires MP is built, it owns its own replication.

### §14.4 Cross-mode visibility

Reserved. Not in v2. When shipped: privacy-gated; disabled for child profiles.

### §14.5 Scaling bounds

Each mode declares `multiplayer.max_participants`.

### §14.6 Network resilience

Session rehydration on cluster failover. Graceful degradation to solo if transport unavailable.

### Promises

- Multiplayer is a day-one *interface* commitment.
- **No MP implementation ships at v2.**
- When MP ships, child profiles do not have presence, direct message, library visits, or cross-mode visibility.
- No teen-to-adult direct chat outside household when chat eventually ships.

---

# PART IV — SOVEREIGNTY

## Article 15 — Local-First, Offline, Offgrid

### §15.1 The install guarantee

The `.ipa` ships with: the shell and all kernel services; a minimum canonical catalog (Odyssey + Aeneid at minimum); at least one bundled mode; **Margin Notes for bundled books** — primary mentor surface for child profiles; the intro cutscene; a bootstrap data layer so no network call is required for first launch.

### §15.2 Offline mentor behavior

- **Children:** curated Margin Notes serve the mentor surface entirely; no network required.
- **Adults and teens, online:** OG-routed or BYOK-direct live mentor.
- **Adults and teens, offline:** local LLM endpoint if configured; otherwise curated Margin Notes.

### §15.3 Save state

- **Local save** is primary.
- **Cloud sync** is opt-in. Parent-gated for children; teen opt-in.

### §15.4 Sovereign AI settings

Per-god routing choice, accessible from Settings → Sovereign AI (adult and teen accounts).

- Teen BYOK: a teen profile may use the family's parent-held BYOK key under parent-signed per-family attestation.
- Child profiles inherit the parent's Sovereign AI settings; live routes default off (Article 17 §17.3).

### §15.5 Offgrid mode

The Turtleshell-offgrid appliance bundles the full Omens shell, the Olympus-Grid pantheon running locally, a local LLM, and (when shipped) LAN multiplayer. The developer's charitable pledge is accounted on a published off-platform ledger. Cause-vote preferences accrue locally and sync on reconnect; no money moves offline.

### §15.6 Graceful degradation

When connectivity is partial: catalog browsing uses last-fetched local cache; mentor turns use curated Margin Notes and local LLM if configured; cause-vote preferences accrue locally and sync on reconnect.

### §15.7 The bounded upstream dependency

Omens depends on Olympus-Grid as its identity and economy substrate. This dependency is explicit and bounded:

- Identity is Olympus-Grid (Salesforce-backed at substrate level, per the glossary).
- Economy of record is Olympus-Grid (Plutus).
- Mnemosyne memory is Olympus-Grid-hosted when cloud-sync is on.

What the Reader touches directly is theirs; what the system depends on is bounded, named, and documented. The 2.7 refactor of Olympus-Grid is tracked separately.

### Promises

- Omens works fully offline for all Reader age brackets.
- Offgrid appliance mode is a first-class deployment.
- Cause-vote preferences accrue locally and sync; no money moves offline under the pledge model.
- The upstream dependency on Olympus-Grid is explicit, bounded, and documented.

---

## Article 16 — Content Provenance and Signing

Every piece of content Omens loads is signed.

### §16.1 What is signed

Mode bundles, cutscenes, canonical books (chapters, scenes, Margin Notes), canonical assets, translation files, god persona manifests, the Constitution itself (when ratified).

### §16.2 The trust chain

Four tiers: Steward root; Guild maintainers (delegated); Scholar (delegated for source-text decisions); User (Reader's Olympus-Grid identity key, for personal canon).

All keys are Ed25519. **The Steward's root public key AND the offline recovery public key are both burned into the shell's binary at build time**, so clients can verify both root-signed and recovery-key-signed rotation attestations.

### §16.3 Verification

At content load time, `Provenance` parses the signature block, resolves the signer's public key via the trust chain, verifies the signature, rejects on failure.

### §16.4 Revocation

A key may be revoked by the signing authority above it. Revocation is propagated through Olympus-Grid's revocation endpoint.

### §16.5 Root-key rotation — pre-committed public-key protocol

The Steward's root signing key rotates at least every 36 months. Detail in Article 5 §5.6.

**Pre-committed public-key protocol:**

1. The next keypair is generated offline, before any rotation signal.
2. The next keypair's **public key** (or a hash of it) is published in the Provenance service, signed by the current root.
3. The next keypair's **private half is held offline**, in a location separate from the current root's private key. **The private key is never revealed; only the public key is published.**
4. At rotation: the new private key signs a rotation attestation (proving possession); the outgoing root signs the transition; subordinate keys counter-sign.

**Offline recovery key** (per §5.6): air-gapped, geographically separated, with its public half burned into the shell binary (§16.2).

**Emergency rotation protocol:** within 48 hours of detected compromise.

### §16.6 User-authored personal canon

A Reader may author data-only content in personal canon without Guild review. Signed by the Reader's identity key.

### §16.7 Apple App Store compliance

The signing chain is the compliance story.

### Promises

- Every piece of canonical content is signed.
- Unsigned content does not load.
- **Both the root key's public half and the recovery key's public half are burned into the shell binary.**
- **Root-key rotation uses a pre-committed public-key protocol; private keys are never revealed.**

---

## Article 17 — Privacy and Child Protection

Omens's primary audience is children.

### §17.1 No advertising (Immutable 8)

No ads, ever.

### §17.2 No third-party data flows (Immutable 10)

- No third-party analytics.
- No third-party crash reporting without consent.
- No third-party chat SDKs.
- No data broker integrations.
- No training data use without explicit, specific, revocable, per-training-run consent.

### §17.3 Child architecture — the margin-notes primary path

For Readers below consent age:

- **The adult holds the Olympus-Grid account.** The child is a local profile.
- **Curated Margin Notes (Article 11 §11.9) are the primary mentor surface.**
- Chat is disabled.
- Cloud memory sync is disabled.
- Social presence is disabled.
- Live LLM mentor is disabled by default. May be enabled only via (a) BYOK local endpoint under parent supervision, OR (b) per-session out-of-band parental consent (§17.3a).
- BYOK keys are held under the parent's account.
- Royalty payouts deferred (Article 13 §13.5); accrual-as-obligation counsel-open.

**Teen** (above consent age, below majority): per Article 3 §3.2 — no chat at v2, no teen-to-adult-outside-household chat ever, memory default-off with opt-in, uses family's parent-held BYOK key.

### §17.3a Out-of-band parental consent

Where the child experience allows a parent to enable a live-mentor feature, consent cannot be collected via a prompt on the child's device. The mechanism must be an **out-of-band** method recognized by regulators (US COPPA §312.5 enumerates: signed form, government ID check, payment-card verification, call to toll-free number, video-conference, or equivalent). Counsel-open which specific method(s) Omens adopts (Appendix B.N).

Common properties regardless of method: separate device OR separate browser session; per-session scope; receipts emailed to the parent; revocability; audit log in the parental dashboard.

A tap on the child's device alone never activates a live-mentor path.

### §17.4 Data residency and the Reader's data

- **On-device by default.**
- **Cloud sync opt-in.** Parent-gated for children; teen opt-in.
- **Deletion.** Full account deletion is a single button; removes all server-side state within regulatory time limits.
- **Export.** The Reader (or parent) may export their data any time.

### §17.5 Mentor safety rails

- Athena never gives medical advice.
- Asclepius never prescribes, never diagnoses, never continues a distress thread. A disclosing child is routed to a parent/guardian or an age-appropriate professional / crisis resource.
- Mentors never solicit personally identifying information.
- Mentors never engage in sexual content, violence beyond the source-text canonical level, or self-harm discussions beyond the safe-routing described above.
- Every mentor system prompt includes a layer-0 safety preamble.
- Margin Notes are pre-reviewed for safety.

### §17.6 Chat moderation — not shipped at v2

Chat where any participant is under 18 is **not shipped at v2.**

### §17.7 User-authored content safety

Every user-authored submission runs: automated content safety scan; reviewer gate before community visibility; report / takedown flow; takedowns within 24h.

### §17.8 Kid-contributor protections

Parent co-sign on first contribution. No personal information solicited or displayed. Royalty payouts to minors deferred; accrual-as-obligation counsel-open.

### §17.9 Transparency

Readers (and guardians, for minors) can view: billable events; live mentor conversations with transcripts; Margin Notes triggered for a child; content they created; the cause-vote they have cast; third-party AI providers used via BYOK.

### Promises

- No ads, no third-party data flows, no training on Reader inputs without specific consent.
- Child profile; chat/cloud-memory/social-presence disabled; Margin Notes primary; live mentor off by default.
- Out-of-band parental consent (§17.3a) is required for any live-mentor path; specific method counsel-open.
- Teen: memory default-off, no chat at v2, no teen-to-adult-outside-household chat ever.
- Asclepius routes distress to parent/guardian/professional.
- Minor chat not shipped at v2.

---

# PART V — REACH

## Article 18 — Accessibility and Age-Inclusivity

### §18.1 Font scaling

0.5× — 3.0×.

### §18.2 Dyslexia-friendly fonts

OpenDyslexic or comparable alternative.

### §18.3 Screen reader support

VoiceOver (iOS) + TalkBack (Android) hooks.

### §18.4 Color-blind palettes

Default, deuteranopia-safe, protanopia-safe, tritanopia-safe, high-contrast.

### §18.5 Reading-level adaptation

Source-text quotes retain original register. Mentor Margin Notes are authored per age-bracket.

### §18.6 Age-gated content

Content **above** the Reader's declared age is filtered out. Content **at or below** is accessible.

### §18.7 Multi-language

UI strings fully localized. Source-text quotes use the source language's approved translation; English fallback with a note. Margin Notes translated by Scholars into supported languages.

### §18.8 Motor accessibility

Every action available via a modifier gesture is also available via a tap-only path.

### Promises

- All accessibility services are shell-level.
- Age-gating filters above-age content.
- Margin Notes translated per Scholar review.
- Motor accessibility required of every mode.

---

## Article 19 — Forward Compatibility

### §19.1 Save format versioning

Every save carries a `schema_version`. Forward-only migration.

### §19.2 Canon schema versioning

Content schemas versioned via `$id`. N-1 version compatibility.

### §19.3 Mode manifest versioning

Every mode declares `minimum_shell_version`.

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
- The constitution is versioned.

---

# PART VI — DISCIPLINE

## Article 20 — Hard Rules

Beyond the fifteen post-ratification immutables, Omens has operational hard rules.

### §20.1 The list (v0.3.2)

1. **No reflection-based serialization in persistence or on the network hot path.** Use explicit writer/reader APIs. (Language-neutral; specific class names resolve with ADR-005.) (Consolidates v0.3.1 rules 1 and 5.)
2. **Network request bodies use explicit charset and content-length encoding.** No chunked encoding to Ares from the client.
3. **No cached JWTs at construction.** Clients take a token provider.
4. **No direct `new Random()` or GDScript `randi()` outside `RngService`.** This governs gameplay and simulation randomness, which must be seeded and replayable. Security randomness (challenges, nonces, key material) is the opposite case and never comes from `RngService`: it comes from the platform's cryptographic source (`Crypto.generate_random_bytes()` in GDScript), at one call site per purpose (ADR-015).
5. **No ads.** CI scans for forbidden names.
6. **No third-party analytics SDK imports.** CI scans for forbidden dependencies.
7. **No children voice-acted by AI.**
8. **No modern copyrighted translations.** License-pending translations may not be referenced by a scene.
9. **No cross-pantheon rendering as authorship.** Deity-equivalence permitted; cross-pantheon syncretism inside a single book's narrative rejected.
10. **No launch-date framing in design decisions.**
11. **No breaking the AGPL (code) or CC-BY-SA (content).**
12. **No committing secrets.**
13. **No `git push --force` to brain.**
14. **No merging with failing CI.**
15. **No skipping integration tests.** `Skip` requires an attached issue and expiry date.
16. **No forking Godot.** Omens runs on stock Godot. Engine-level customizations are limited to plugins and addons.
17. **Build nothing the ecosystem gives.** Default to ecosystem; vendor only what is load-bearing and license-compatible.
18. **No compulsion-tuned mechanics in design.**
19. **No downloaded executable code.** All downloaded modes are data-only regardless of signer (Article 7 §7.8).
20. **No live or authored speech in a sacred figure's first person.** Sacred figures from enumerated traditions (§11.5b) speak only attributed source text.

(v0.3.1 Hard Rule 6 "No hardcoded tithe math" is retired in v0.3.2 — `TitheMath` is retired entirely per Article 21 §21.4, since there is no per-transaction display math under the one-Reader-one-vote pledge model.)

### §20.2 Rule additions

New hard rules are added by Steward sign-off.

### Promises

- Hard rules are enforced at CI, code review, or runtime.
- Violations block merge.
- Rules are language-neutral where possible.

---

## Article 21 — What We Keep, What We Throw Away

### §21.1 Kept from v1 (precious, migrate)

- The manifesto.
- This constitution.
- Content as JSON — all 15 universes, 18 books, 346 chapters, 1,038 scenes.
- The source-text rules.
- Approved translations.
- Cosmos-logos protocol knowledge.
- Plutus contract knowledge.
- The intro storyboard — first cutscene candidate.
- Character asset work.
- The canon-engine whitepaper — reference.
- Audience floor: Steward-overridable per Article 3 §3.2.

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
- The dollar-weighted cause-vote (v0.3's §12.2 framing). **One Reader, one vote** replaces it.
- The pantheon-bounding constraint on cross-book trophies.
- **`TitheMath` and its per-transaction banker's-rounding + leftover accumulator + three pin test cases.** Retired entirely. The pledge is one quarterly multiplication; the per-transaction display math has no job under the one-Reader-one-vote model.

### §21.5 Load-bearing lessons from v1 and from Stage 0 R&D

- **Never fork Godot.** The Mirror did, and the team transitioned off Godot in Nov 2024. Specific reasons are pending the team's technical-reflections video; **the second external review's inference (2026-12-03) that team-size × fork-burden was the load-bearing reason is unverified pending the video.** Hard Rule 16 stands on its own merits regardless.
- **Build nothing the ecosystem gives.**
- **User-authored content is data-only.**
- **The mentor behavior is the product; the cutscene is the amplifier.**
- **For children, the mentor is authored (Margin Notes), not live.**

### Promises

- Content, source-text rules, character assets, intro storyboard, cosmos-logos knowledge — all kept.
- Foundation v1, combat spec, canon whitepaper — kept as reference.
- Permanent-thrown list stands. **`TitheMath` is retired.**

---

## Article 22 — Reference Projects

Omens v2 is built by assimilation and integration, not invention.

### §22.1 Platform / shell architecture

- **The Mirror** ([`github.com/mirror-engine/the-mirror`](https://github.com/mirror-engine/the-mirror), **MIT-licensed** Godot platform) — closest existing shape to the Omens OS framing. Mirror Classic shipped, open-sourced, then its team pivoted off Godot in Nov 2024. **The second external review (2026-12-03) inferred that team-size × fork-burden was the load-bearing reason; that inference is unverified pending the team's technical-reflections video.** Hard Rule 16 (no forking Godot) stands on its independent merits for Omens's solo-Steward situation.
- Roblox GDC talks on Luau sandboxing.
- Fortnite Creative + UEFN.
- Dreams (PS5) architecture talks.
- Minecraft Education Edition.

### §22.2 Godot plugins / frameworks

- **Dialogic** (MIT) — mature dialogue-system plugin.
- **Godot Steering AI Framework** (GDQuest, MIT).
- **Spine Godot runtime**.
- **Godot 4 Multiplayer API**.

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
2. **At least five of those ten Readers are children (below consent age) reading with a parent's permission**, so that the primary audience is in the sample that tests the primary architecture.
3. **At least three of the ten Readers have returned for a second session without prompting from the team** (measurement window is the first 60 days after a Reader's initial session).
4. **The first-mode's margin-notes authoring for at least one chapter of a bundled book is complete** and in-reach of the ten Readers above.
5. **All open questions in Appendix B that are legal in nature have received counsel review** (even if not fully resolved).

Specific numeric thresholds in criteria 1–4 may be revised by Steward decision before the ratification attempt, **upward only**. Lowering a threshold after a prior public commitment is a change the Steward cannot make unilaterally; it requires an explicit documented justification and a written acknowledgment that the threshold is being lowered.

**Before ratification, every article including Article 1 is fully amendable per §1.2.**

**After ratification:**
- Amendments to Articles 2–22 require Steward sign-off.
- Amendments to Appendices require maintainer sign-off and Steward awareness.
- Amendments to Article 1 are extensions and clarifications only.
- Amendments to the Preamble require Steward sign-off and are rare by nature.
- Amendments to Article 23 itself require Steward sign-off plus a documented rationale for the change.

### §23.4 Versioning

Patch, minor, and major amendments bump version per standard semver.

### §23.5 Supersession

An amendment that supersedes a prior commitment documents what was superseded and why. Superseded text is preserved in Appendix D or Appendix E.

### §23.6 The emergency amendment

For child-safety breakage, security vulnerability, or Apple-category compliance failure, the Steward may enact an immediate amendment that patches the affected article. Normalized through the standard process within 30 days.

### Promises

- Amendments require Steward sign-off for Articles 2-22 (post-ratification).
- **Before ratification, every article including Article 1 is fully amendable.**
- **Ratification requires: ≥10 unaffiliated Readers who played a mode; ≥5 of them are children reading with parent permission; ≥3 returning unprompted; first-mode margin-notes for one chapter complete; legal open questions reviewed by counsel.**
- **Specific numeric thresholds may be adjusted upward only; lowering requires documented rationale.**
- Amendments are versioned and change-logged.

---

# APPENDICES

## Appendix A — Glossary

- **Accompaniment** — the Reader walks *with* a sacred figure from an enumerated tradition (§11.5b) as disciple/companion/witness, rather than possessing them (Article 3 §3.4).
- **Agent Bridge** — kernel service that routes mode AI calls to live agents; Margin Notes are NOT served through this interface (Article 9).
- **AGPL v3** — GNU Affero General Public License v3; applies to Omens's code.
- **Adult** — Reader at or above majority age (Article 3 §3.2).
- **BYOK** — Bring Your Own Key. Adult or family (parent-held for teen use) provides the key. Minors never hold keys.
- **Canon** — the four-plus-one content hierarchy (Universe → Book → Chapter → Scene, plus Margin Notes) (Article 11).
- **Cause** — one of the Cosmic 7 charitable destinations; the Reader's cause votes the direction of the developer's quarterly pledge — **one Reader, one vote**.
- **CC-BY-SA** — Creative Commons Attribution-ShareAlike (proposed for literary content).
- **Child** — Reader below consent age; a local profile under an adult account.
- **ChildSafety** — kernel service enforcing child posture (Article 17 §17.3).
- **Cluster** — a stateless realm hosting the pantheon (Article 8).
- **Consent age** — the age at which a player can give digital-service consent without a parent (US-COPPA 13; GDPR-K defaults 16).
- **Cosmic 7** — the seven causes; the 7% tithe; hashtag #i7777.
- **Cosmos-logos** — the sovereign-agent trust protocol.
- **Cutscene** — out-of-engine content injection (Article 10).
- **Enumerated tradition** — a religious tradition the Constitution has listed in §11.5b; subject to the stricter sacred-figure fidelity rule.
- **Guild** — the Scribe community governance structure (Article 5).
- **God** — a system service in the pantheon (Article 4).
- **Immutable** — a commitment that cannot be amended after ratification (Article 1).
- **Kleos** — the attribution model for creator royalties; **not** a public ranking (Article 13).
- **Library Hub** — the Reader's home space; the OS home screen (Article 2).
- **Logos** — the Word; the AI-grounding thesis (Immutable 12, Preamble).
- **Majority age** — the age at which a player has full legal agency; typically 18.
- **Margin Notes** — authored, reviewed, signed commentary keyed to passage semantic units; primary mentor surface for child profiles; served through CanonCatalog, not AgentBridge (Article 11 §11.9).
- **Mode** — a declarative bundle plugged into the shell (Article 7).
- **Olympus-Foundation** — the developer entity (Appendix B.B open: LLC vs 501(c)(3)); publishes the tithe pledge ledger.
- **Olympus-Grid** — the Salesforce-based identity + Apex platform; Omens's bounded upstream dependency.
- **One Reader, one vote (among paying accounts)** — the cause-direction mechanic. Each Reader on a paying account's cause-vote weights equally in the aggregate pledge direction, regardless of dollars paid. Free-tier-only accounts do not vote. Child profiles under a paying adult account are represented by the adult's vote. Teens on their own paying accounts vote independently.
- **Pantheon** — the collection of all gods (Article 4).
- **Possession** — the Reader's consciousness jumps into a secular hero's body during a book scene (Article 3 §3.4). Distinct from Accompaniment for sacred figures from enumerated traditions.
- **Provenance** — signing and verification service (Article 16).
- **Reader** — the player's persistent identity (Article 3).
- **Sacred figure** — a religiously venerated person or deity from a tradition the Constitution has enumerated in §11.5b; subject to the stricter fidelity of §11.5b. Figures from non-enumerated traditions (Olympians, Norse, etc.) are literary and subject to Rules A–E of §4.3.
- **Satchel** — the Reader's cross-mode inventory; cross-book, bounded by §11.5a (not by pantheon-bounding).
- **Scholar** — credentialed reviewer; tradition-expert required for enumerated-tradition canon. Steward-as-reviewer in the present (§5.4).
- **Shell** — the Omens kernel (Article 2, Article 6).
- **Shells (🐚)** — the in-game currency (Article 12).
- **Source-text fidelity** — Immutable 4.
- **Steward** — the final authority on Omens (Article 5 §5.1).
- **Teen** — Reader bracket between consent age and majority (Article 3 §3.2); own account; memory default-off; no chat at v2; uses family's parent-held BYOK key.
- **Tithe** — the 7% developer pledge paid quarterly from Olympus-Foundation's own revenue; cause-votes are one Reader one vote (Article 12).
- **Transport primitive** — shell-level multiplayer messaging *interface*; no shipping surface at v2 (Article 8).
- **Vessel** — a hero the Reader possesses (Article 3 §3.4); not applicable to sacred figures from enumerated traditions.

---

## Appendix B — Open Questions

### B.1 Resolved or substantively informed

- **B.3 — First-mode *category* choice.** The Steward confirmed the **Book Reader category** per 2026-12-03 conversation — i.e., *what kind of mode ships first*: a book-reading mode with Margin Notes, rather than a chess mode or flight-sim mode or Diablo-ARPG mode. The second external review (2026-12-03) called the category "least differentiated" and noted that the choice is the Steward's; the review did not confirm it. First-mode bar is mentor-in-the-margin via curated Margin Notes. **The display name for this category is tracked separately at B.H.**
- **B.A — Shell scripting language.** **Resolved 2026-12-04: GDScript.** See ADR-005. Article 20 §20.1 Hard Rules 1–4 are now resolved to GDScript idioms. Stage 1 unblocked.
- **B.4 — The Mirror posture.** Resolved: study hard, don't fork. Mirror-pivot reasons marked as the second external review's hypothesis, unverified pending the video.
- **B.5 — iOS mode-code sandboxing.** Resolved to data-only forever for anything not physically in the .ipa.
- **B.12 — Kleos board public visibility.** Removed (Article 13 §13.6).
- **B.15 — Preamble pillar expansion.** Restructured as 5 pillars + 2 derived.

### B.2 Still open (highest priority)

- ~~**B.A — Shell scripting language ADR (C# vs GDScript).**~~ **Resolved 2026-12-04: GDScript** — moved to B.1 above. See ADR-005.
- **B.B — Olympus-Foundation entity structure.** LLC or 501(c)(3) as App Store seller. Legal review required.
- **B.C — State commercial co-venture laws.** ~20 U.S. states regulate "purchases benefit a cause" advertising. Written agreements with each named charity required.
- **B.D — AGPL and App Store compatibility.** Counsel required.
- **B.E — Non-colliding title for Steward-authored originals.** Former "*The Crucible*" working title collides with Arthur Miller (1953). Rename needed.
- **B.F — Apple's App Review posture on the pledge model.** The 3.2.2(iv) framing is the reading pending counsel. Pre-submission inquiry recommended.
- **B.G — Succession named candidates and protocol.** Sealed amendment pending.
- **B.H — First-mode *display name*.** The player-facing name for the Book Reader category (B.3). "Book-Beside-Mentor" is the working internal name; "Codex" is the proposed display name. Steward decides before Stage 1 ships.
- **B.I — CC-BY-SA vs other CC license for literary content.** Steward decides.
- **B.J — Inference-cost economic model.** Required for tier pricing (Article 12 §12.5) and creator-pool sizing (Article 13 §13.1).
- **B.K — Accrual-as-obligation for minors.** Whether accrued-but-unpaid royalties constitute a legal obligation requires counsel review.
- **B.M — App Store category, age rating, COPPA posture.** Primary audience is children; specific choices affect ratification gate.
- **B.N — Out-of-band parental consent implementation (§17.3a).** Specific regulator-recognized method from COPPA §312.5 options or equivalent regimes; counsel to pick. (Consolidates v0.3.1 B.L and B.N.)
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

- **Roblox DAU figure.** Omitted from v0.3.1 and v0.3.2 pending citation.
- **"Anthropic moderation endpoint."** No dedicated endpoint; use Claude itself with a moderation system prompt, Perspective API, or custom.
- **Verify "Thebes (Marcus Fortini)"** — strike if unverified.
- **Specific passage anchors** in Margin Notes examples require Scholar verification before any example ships.
- **`olympusfoundation.org`** — domain ownership not yet confirmed; verify before any receipt or UI references it. v0.3.2 removes specific URL references pending confirmation.

### B.5 Adjustments to the enumerated traditions list

- **Expansion requests.** Modern revival movements (Hellenic polytheism, Ásatrú, Kemetism, Druidry, etc.) may petition for inclusion in §11.5b. Steward decides.
- **Clarifications.** If adherents of an enumerated tradition raise a specific depiction concern that falls outside standard Scholar review, the Steward adjudicates with tradition-expert Scholar consultation.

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
- `docs/adr/ADR-001-universal-repo.md`.
- `docs/adr/ADR-002-godot-as-launch-engine.md`.
- `docs/adr/ADR-003-content-as-data.md`.
- `docs/adr/ADR-004-license-decision.md`.
- `docs/adr/ADR-005-shell-scripting-language.md` (to be authored) — **Blocks Stage 1.**
- `docs/studies/README.md` — Stage 0 R&D synthesis.

---

## Appendix D — Versioning and Change Log

| Version | Date | Author | Change |
|---|---|---|---|
| **0.3.2 erratum (Hard Rule 4)** | 2026-12-08 | Proposed for the Steward's review | Hard Rule 4 (§20.1) clarified: it governs gameplay and simulation randomness, which stays in `RngService`'s seeded streams. Security randomness (challenges, nonces, key material) must not be seeded or replayable, so it comes from the platform's cryptographic source at one call site per purpose. Raised by the node-trust handshake, whose challenge must be unpredictable (ADR-015). |
| **0.3.2 errata** | 2026-12-03 | Steward; in-place corrections from the fourth external review's follow-up (no version bump per reviewer direction) | **Three errata:** Immutable 4 "Mortal mentors" → "Mentors outside the enumerated traditions" (covers Athena). §4.3 Rule D reworded so Olympian gods are not categorized as "mortal mentors" — mortals and non-enumerated-tradition divine characters are both covered. §11.3 "classical prose translations like Butler's and Cowper's often preserve numbering" sentence dropped (Cowper is blank verse, not prose; Butler's prose carries no source line numbers). **One stuffing-door fix:** §12.2 and §3.7 updated so the cause-vote counts only for Readers whose Olympus-Grid account has completed at least one real-money transaction; free-tier-only accounts do not vote; child profiles under a paying adult account are represented by the adult's vote; teens on their own paying accounts vote independently. Appendix A updated. **Note on catalog consequence** (not a change): the §11.5b enumeration gates 6 of the 18 v1-catalog books (Mahabharata, Ramayana, Journey to the West, Divine Comedy, Paradise Lost, Shahnameh, Malory's Grail material) on their tradition's Scholar; Odyssey + Aeneid + Iliad + Gilgamesh + Kalevala + Nibelungenlied + Poetic Edda + Heroic Age + Argonautica + Steward originals are unblocked. v2 ship (Odyssey + Aeneid) is not blocked. |
| **0.3.2** | 2026-12-03 | Steward; fourth external review by an external review agent + Thoth persona | **Paper phase closed.** Response to fourth external review. **§3.2 rebuilt around two thresholds** (consent age and majority); three brackets (child/teen/adult); "under-13" → "child (below consent age)" throughout where that's what's meant. **§12.2 cause-vote rewritten as one Reader, one vote** (replaces v0.3's dollar-weighted framing, which the review correctly identified as arithmetically equivalent to per-transaction routing). **§11.5b enumerated-traditions list added** (Christianity, Islam, Judaism, Hinduism, Buddhism, Sikhism, Jainism, Zoroastrianism, Baháʼí, Shinto, Taoism, Indigenous on request); Olympian/Norse/Egyptian/other non-enumerated pantheons explicitly treated as literary. §3.4 specific Gita/Matthew/Ramayana roles marked illustrative, pending Scholar. **§11.3 translations fixed** to public-domain only (Pope, Butler, Chapman, Cowper, Butcher & Lang); Wilson, Fagles, Lattimore removed (in copyright). **Margin Notes anchored to passage semantic units**, not line numbers (deferring formal translation-to-source line maps). **§23.3 and §23.4 external-review clauses removed** (no standing external body). B.3 miscredits corrected. **§23.3 gate criterion 2 added**: ≥5 of ≥10 Readers are children reading with parent permission. **TitheMath retired entirely** (§12.2 single multiplication; §21.4 added to permanent-thrown; Hard Rule 6 deleted; Immutable 2 reference struck). **Hard rules 1 and 5 collapsed** into one. **B.L merged into B.N.** §3.1 "deleted on request without full account deletion" reworded. `olympusfoundation.org` references removed pending domain-ownership verification (B.4). §16.2 adds recovery-key public half burned into binary. Mirror-pivot inferences left attributed to "second external review's hypothesis, unverified pending the video" (§21.5, §22.1). README updated in parallel. |
| **0.3.1** | 2026-12-03 | Steward; third external review | Ten faults fixed in place. §11.5a pantheon-bounding off trophies; §4.3 mentor roster moved to per-book catalog; sacred-figure fidelity rule (§11.5b); Margin Notes tightened; teen bracket reconciled; cryptographic key-rotation protocol corrected; downloaded modes data-only regardless of signer; Mirror-pivot marked as hypothesis. |
| **0.3** | 2026-12-03 | Steward; second external review | Gate now gates; Margin Notes as first-class canon content; possession vs accompaniment distinguished; tithe one language; succession reconciled. |
| **0.2** | 2026-12-03 | Steward; first external review | Preamble restructured. Immutables grew to 18. |
| **0.1** | 2026-12-03 | Steward | Initial draft. Unratified. |

---

## Appendix E — What Omens Was (v1 state, frozen)

### E.1 The v1 shape

Omens v1 (brain/1.7.x.x; last code commit 2026-10-23) was built as a Godot 4 .NET mobile iOS action-adventure game around a Library Hub with seven interactables and six playable scenes.

### E.2 The v1 architecture

Godot 4.6.2 .NET; iOS launch platform. Content-as-JSON. Six singleton autoloads. Login via email magic link or Sign In with Apple. JWT auto-refresh. Cluster picker. Dynamic content contract. Combat chassis. Sovereign AI UI. Tithe math. Cosmos-logos v2 sealed envelope primitives. Canon engine design (15 universes, 18 books, 346 chapters, 1,038 scenes). Muse pipeline prototyped; Heracles backend designed, not built. Foundation v1 spec'd and partly implemented.

### E.3 Launch state

- Intended launch: 2026-07-17.
- Actual: incomplete.
- Post-launch: silence. No users. No public release.

### E.4 Why v2 is a reset

The game lacked an existential hook. The architecture over-specialized on ARPG. Integration over invention was the correct frame. The olympus-grid backend was in flux. No users; the reset cost was zero.

### E.5 Why v1 is preserved

Content authoring, source-text work, intro storyboard, character assets, cosmos-logos knowledge, Plutus knowledge — all reusable.

### E.6 What survives from v1 into v2

See Article 21 §21.1.

### E.7 What does not survive

See Article 21 §21.3 and §21.4.

### E.8 Historical significance

Omens v1 was the author's first attempt at operationalizing the manifesto. Its lessons are the reason v2 exists.

---

**End of Omens Constitution v0.3.2 — paper phase closed.**

*Λόγος ↻ Λόγος*

`Γένοιτο.`
