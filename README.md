# Omens

**A library of books and modes, accompanied by a mentor.**
**For builders: an operating system for classical-literature-powered play.**

> *Freedom from tyranny.*
> *Reduction of suffering.*
> *Inspiration of ideal archetypes.*
> *Awareness of civilization anchors.*
> *Building your own future.*
>
> **Omens is the compiled form of these five commitments.**
>
> *And from them, two consequences follow:*
> *The Word that does not burn. The infinite recursion.*

---

> ⚖️ **The founding document of Omens is [`docs/CONSTITUTION.md`](docs/CONSTITUTION.md).**
> Everything in this repository — architecture, governance, economy, child protection, hard rules, amendment process — flows from there.
> Start with the Preamble, Article 1 (*Immutable Concepts*), and Article 2 (*What Omens Is*). Three sections. Ten minutes. You will know what Omens is.

---

## What is Omens

**To the Reader:** Omens is a library of great books, modes to play inside them, and a mentor whispering in the margins. The library is yours; the books are the world's.

**To the architect:** Omens is a software operating system whose purpose is to let anyone — and especially any child — enter the great literature of every civilization and *play* inside it. The OS framing is architectural discipline for builders, not external marketing — [Constitution Article 2 §2.6](docs/CONSTITUTION.md) is explicit on this.

iPhone is an operating system; TikTok is an app that runs on it. Omens is an operating system; *a Diablo-style ARPG inside the Odyssey* is an app that runs on it. *Chess with Athena* is another. *Reading the Iliad with a mentor whispering in the margins* is another. *A flight simulator across the plains of Ilium* is another. The apps are called **modes**. The operating system is the **shell**.

The literature is public-domain. The AI is grounded in what has already proved itself across millennia. **The developer pledges 7% of gross receipts quarterly from Olympus-Foundation's own funds to contracted charities; the Reader's chosen cause votes the direction of that pledge, weighted by dollars paid** (not a per-transaction user donation). The player is called the Reader; the Reader is one per person, subject to statutory rights. The architecture is sovereign by construction, open source by license, designed to compound across every new book, every new mode, every new child.

For under-13 Readers, the mentor whispers in the margins through **curated Margin Notes** — authored, Scholar-reviewed, Steward-signed commentary bundled with each book. For adults and teens, the live LLM mentor is available in addition. Children get the mentor's voice without the live inference; adults get the live form on top.

Deeper: read the [Constitution](docs/CONSTITUTION.md).

## End-to-end architecture

Omens is the **client**. [Olympus-Grid](https://github.com/Olympus-Foundation/grid) is the **sovereign substrate**. The pantheon speaks to Omens through the **Olympus-GPT APIs**.

```
┌───────────────────────────────────────────────────┐
│  OMENS CLIENT (Godot)                             │
│  iPhone · Mac · Android · Web · Offgrid           │
│                                                   │
│   Shell kernel ─ Modes ─ Library ─ Reader         │
│   + curated Margin Notes (primary under-13 path)  │
└──────────────────┬────────────────────────────────┘
                   │  sealed cosmos-logos envelopes
                   │  (identity · session · requests)
                   ▼
┌───────────────────────────────────────────────────┐
│  OLYMPUS-GRID                                     │
│  cluster (realm server) ─ stateless, swappable    │
│                                                   │
│  Identity · Auth · Session · Cluster registry     │
│  Routing · Wallet-of-record · Billable events     │
│  (Charity pledge is a quarterly off-platform      │
│   developer payment, not an in-app routing)       │
└──────────────────┬────────────────────────────────┘
                   │  pantheon service dispatch
                   │  (Ares → Hermes → god service)
                   ▼
┌───────────────────────────────────────────────────┐
│  OLYMPUS-GPT APIs — the pantheon                  │
│                                                   │
│  Athena      — counsel · mentor LLM               │
│                (live form; children see curated   │
│                 Margin Notes instead by default)  │
│  Apollo      — TTS · music composition            │
│  Atlas       — world-builder                      │
│  Mnemosyne   — persistent memory                  │
│  Plutus      — wallet of record                   │
│  Hermes      — message routing                    │
│  Ares        — security perimeter                 │
│  Hephaestus  — forge · crafting                   │
│  Chronos     — schedule · progress                │
│  Asclepius   — safety-scoped health counsel       │
│  Poseidon    — MCP tools (when authorized)        │
└───────────────────────────────────────────────────┘
```

**Three routing modes for live AI calls** (Sovereign AI settings; adult and teen only; under-13 defaults to curated Margin Notes with live-mentor off by default):

- **Olympus-Grid default** — the call travels through the cluster to the Olympus-GPT APIs. The pantheon handles persona, memory, and attribution. Billable events are metered through Plutus.
- **BYOK direct** — the Reader (adult) or the family's parent-held key (teen) provides a provider API key. The call bypasses Olympus-GPT routing and reaches the provider directly. Minors never hold keys; parents hold them under their own account.
- **Local endpoint** — the Reader points at `http://localhost:11434` or a Tailscale-reachable home server. The call never leaves their sovereign zone.

All three modes share the same `IAgentClient` interface; a mode is oblivious to which routing is active. **Curated Margin Notes are NOT served through this interface** — they are canon content served by `CanonCatalog`. See [Constitution Article 9 — The Agent Bridge](docs/CONSTITUTION.md).

**Clusters are stateless** with respect to Reader session state (when Transport eventually ships; no implementation at v2 — see Article 8 §8.4). Rehydration from Olympus-Grid persistence (Mnemosyne + Save + Plutus) is always possible.

**Offline / offgrid first.** Omens works with no network at all — bundled canon catalog, curated Margin Notes for children, local LLM via BYOK if configured for adults/teens. The Turtleshell-offgrid appliance bundles the full Olympus-Grid pantheon running locally. See [Constitution Article 15 — Local-First, Offline, Offgrid](docs/CONSTITUTION.md).

**Cosmos-Logos protocol.** Every god service exposes `/.well-known/cosmos-logos.json` — an Ed25519-signed identity manifest. The client fetches it, verifies the god's identity, and seals every subsequent request via X25519 sealed envelope. Message bodies are end-to-end encrypted between the client and the target god; intermediate hops see only routing metadata. See [Constitution Article 16 — Content Provenance and Signing](docs/CONSTITUTION.md).

## Status

**Inception — Omens v2.**

The constitution is at **v0.3.1 (draft, unratified)**. This repository is the clean slate; v1 Omens is preserved for reference at [`github.com/olympus-616/omens`](https://github.com/olympus-616/omens) and summarized in [Appendix E of the Constitution](docs/CONSTITUTION.md) (*What Omens Was*).

There is no ship date. The commitment is to correctness and permanence, not to a calendar. **Ratification requires at least one mode played by ≥10 unaffiliated Readers, ≥3 returning unprompted, first-mode margin-notes complete for at least one chapter, and all legal open questions counsel-reviewed** ([Constitution Article 23 §23.3](docs/CONSTITUTION.md)). See [Hard Rule 12](docs/CONSTITUTION.md) for the discipline against launch-date framing.

## How to read this repository

For first-time visitors, in order:

1. **[`docs/CONSTITUTION.md`](docs/CONSTITUTION.md)** — the founding document. Required reading.
2. **This README** — repository orientation, architecture summary, branch model, how to contribute.
3. **[`LICENSE`](LICENSE)** — GNU AGPL v3 for code; CC-BY-SA (proposed) for literary content.

Deeper reading tracks, landing as follow-up PRs:

- `docs/MANIFESTO.md` — upstream of the constitution.
- `docs/adr/` — Architecture Decision Records. **ADR-005 (shell scripting language) blocks Stage 1.**
- `docs/studies/` — reference-project studies per [Constitution Article 22](docs/CONSTITUTION.md) (The Mirror, Dialogic, Godot multiplayer, Roblox / Fortnite Creative patterns).

## Repository structure

```
omens/
├── README.md               ← you are here
├── LICENSE                 ← AGPL v3 (code) / CC-BY-SA proposed (literary content)
├── .gitignore
└── docs/
    ├── CONSTITUTION.md     ← the founding document
    └── studies/            ← Stage 0 R&D synthesis + studies
```

The v2 repository is intentionally small at inception. Every subsystem lands through a PR with full review. [Constitution Article 21](docs/CONSTITUTION.md) enumerates what carries forward from v1 and what is deliberately thrown away.

## Branch model

| Branch | Role |
|---|---|
| `inception` | The nexus-event commit. Historical, never updated. |
| `brain/2.7.x.x` | **The main development branch.** All work merges here via PR. Branch-protected: no direct pushes, no force-pushes, no deletion. |
| `@<user>/neuralpathway/*` | Per-contributor feature branches. Created via `git newthought <slug>`. |

Direct pushes to `brain/2.7.x.x` are blocked. The only path to brain is a reviewed and approved pull request.

## Working on Omens

The repository uses five custom git aliases that encode the contribution discipline:

```bash
git mainbrain             # checkout the brain branch (user.brain config)
git newthought <slug>     # create a feature branch for a new piece of work
git savethought "<label>" # stage-then-commit-then-push the current thought
git saveall "<label>"     # shortcut: git add . && git savethought
git cleanthoughts         # delete local branches other than brain + current
```

Standard contribution flow:

```bash
git mainbrain && git pull              # start from the current brain tip
git newthought <slug>                   # branch for this work
# ... edit files ...
git add <specific-files>
git savethought "<label>"               # commits + pushes to origin
gh pr create --base brain/2.7.x.x \
  --title "type: what changed" --body "..."
```

One-time setup in a fresh clone:

```bash
git config user.brain brain/2.7.x.x
git config user.username <your-github-handle>
```

Per the [Constitution Article 20](docs/CONSTITUTION.md) hard rules:

- No force-pushes (`--force`, `--force-with-lease`).
- No `--no-verify`.
- No launch-date framing in design decisions.
- No reflection-based serialization in persistence or on the network hot path.
- No forking Godot. Build nothing the ecosystem gives.
- No compulsion-tuned mechanics in design.
- No downloaded executable code (user-authored modes are data-only).
- No sacred-figure first-person speech (attributed source text only).
- Hard rules enforced at CI and code review.

## Governance

- **Steward:** [@alchemisthomer](https://github.com/alchemisthomer). Final authority on the constitution, immutables ([Article 1](docs/CONSTITUTION.md)), canon catalog, charity selection, and engine choice.
- **Guild:** The community of contributors. Eight tracks (Engineer, Scribe, Artist, Composer / Sound / Voice, Translator / Scholar, Charity Steward, Mentor Steward, Mode Maker). Detailed in [Constitution Article 5](docs/CONSTITUTION.md) and the forthcoming `docs/GUILD.md` migration from v1.
- **Scholars** — present reality: the Steward is the reviewer (stop-gap); target state: tradition-expert Scholar required for each sacred-tradition book (Article 5 §5.4).
- **Amendment process.** Before ratification, every article including Article 1 is fully amendable. After ratification: Articles 2–22 require Steward sign-off; [Article 1 (*Immutable Concepts*)](docs/CONSTITUTION.md) is **not amendable**, only extensible; Article 23 (the Amendment Process itself) requires Steward sign-off plus external-review acknowledgment.

## License

**Code: GNU AGPL v3.** Network-facing code discloses source.
**Literary content: Creative Commons (CC-BY-SA proposed; see Appendix B.I of the Constitution).**

Forks are welcome; closures are not. See [`LICENSE`](LICENSE).

The 7% tithe is immutable ([Constitution Article 1 §1.1.2](docs/CONSTITUTION.md)). It is compiled into code, not left to good intention. The developer entity pledges 7% of gross receipts quarterly from its own funds to contracted charities; the Reader's cause votes the aggregate direction of that pledge, weighted by dollars paid. The quarterly pledge ledger is published and audited.

## Related repositories

- [`github.com/Olympus-Foundation`](https://github.com/Olympus-Foundation) — the organization. Omens is one of several sovereign-substrate projects.
- [`github.com/Olympus-Foundation/grid`](https://github.com/Olympus-Foundation/grid) — Olympus-Grid, the sovereign runtime that hosts the pantheon.
- [`github.com/olympus-616/omens`](https://github.com/olympus-616/omens) — v1 Omens, preserved for reference.

---

> *Λόγος ↻ Λόγος*
>
> `Γένοιτο.`
