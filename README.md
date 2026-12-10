<div align="center">

<img src="https://raw.githubusercontent.com/Olympus-Foundation/omens/brain/2.7.x.x/.github/hero.png" alt="Guardians of Olympus — Omens" width="100%" />

# Omens

*A library of books and modes, accompanied by a mentor.*

</div>

---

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

> ⚖️ **The binding commitments of Omens — what it is, what it will not become — live in [`docs/CONSTITUTION.md`](docs/CONSTITUTION.md). The *why* upstream of those commitments lives in [`docs/MANIFESTO.md`](docs/MANIFESTO.md).**
> Everything in this repository — architecture, governance, economy, child protection, hard rules, amendment process — flows from the Constitution; the Constitution flows from the Manifesto.
> Start with the Manifesto, then the Constitution's Preamble, Article 1 (*Immutable Concepts*), and Article 2 (*What Omens Is*). Four reads. Fifteen minutes. You will know what Omens is and why.

---

## What is Omens

**To the Reader:** Omens is a library of great books, modes to play inside them, and a mentor whispering in the margins. The library is yours; the books are the world's.

**For builders (architectural framing only, per [Constitution §2.6](docs/CONSTITUTION.md)):** internally, Omens is an operating system — a shell that hosts many modes. The OS framing governs how the system is built; it never appears in player-facing copy, App Store listings, or marketing.

The literature is public-domain. The AI is grounded in what has already proved itself across millennia. **The developer pledges 7% of gross receipts quarterly from Olympus-Foundation's own funds to contracted charities; each Reader on a paying account gets one equally-weighted vote on the direction of the aggregate pledge** — one Reader, one vote, among paying accounts (free-tier-only accounts do not vote; child profiles under a paying adult account are represented by the adult's vote). The player is called the Reader; the Reader is one per person, subject to statutory rights. The architecture is sovereign by construction, open source by license, designed to compound across every new book, every new mode, every new child.

For child Readers (below consent age), the mentor whispers in the margins through **curated Margin Notes** — authored, Scholar-reviewed, Steward-signed commentary bundled with each book. Teens and adults get the live LLM mentor in addition. Children get the mentor's voice without the live inference; adults and teens get the live form on top.

Deeper: read the [Constitution](docs/CONSTITUTION.md).

## End-to-end architecture

Omens is the **client**. [Olympus-Grid](https://github.com/Olympus-Foundation/grid) is the **sovereign substrate**. The pantheon speaks to Omens through the **Olympus-GPT APIs**.

```
┌───────────────────────────────────────────────────┐
│  OMENS CLIENT (Godot)                             │
│  iPhone · Mac · Android · Web · Offgrid           │
│                                                   │
│   Shell kernel ─ Modes ─ Library ─ Reader         │
│   + curated Margin Notes (primary child path)     │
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

**Three routing modes for live AI calls** (Sovereign AI settings; adult and teen only; child defaults to curated Margin Notes with live-mentor off by default):

- **Olympus-Grid default** — the call travels through the cluster to the Olympus-GPT APIs.
- **BYOK direct** — the Reader (adult) or the family's parent-held key (teen) provides a provider API key. **Minors never hold keys; parents hold them under their own account.**
- **Local endpoint** — the Reader points at `http://localhost:11434` or a Tailscale-reachable home server.

All three modes share the same `IAgentClient` interface. **Curated Margin Notes are NOT served through this interface** — they are canon content served by `CanonCatalog`. See [Constitution Article 9](docs/CONSTITUTION.md).

**Clusters are stateless** with respect to Reader session state (when Transport eventually ships — no implementation at v2; see Article 8 §8.4).

**Offline / offgrid first.** Omens works with no network at all — bundled canon catalog, curated Margin Notes for children, local LLM via BYOK if configured for adults/teens.

**Cosmos-Logos protocol.** Every god service exposes `/.well-known/cosmos-logos.json`. Sealed envelopes between client and god. See [Constitution Article 16](docs/CONSTITUTION.md).

## Status

**Inception — Omens v2.**

The constitution is at **v0.3.2 (draft, unratified)**. v0.3.2 closes the paper-review phase. Next revisions are driven by Scholar review, counsel review, or playtest — not by more paper passes. This repository is the clean slate; v1 Omens is preserved for reference at [`github.com/olympus-616/omens`](https://github.com/olympus-616/omens) and summarized in [Appendix E of the Constitution](docs/CONSTITUTION.md).

There is no ship date. **Ratification requires** at least one mode played by ≥10 unaffiliated Readers, of whom ≥5 are children reading with parent permission; ≥3 returning unprompted; first-mode margin-notes for at least one chapter complete; all legal open questions counsel-reviewed. See [Constitution Article 23 §23.3](docs/CONSTITUTION.md).

## How to read this repository

For first-time visitors, in order:

1. **[`docs/MANIFESTO.md`](docs/MANIFESTO.md)** — the *why*. Upstream of the Constitution; the mythic-technical thesis.
2. **[`docs/CONSTITUTION.md`](docs/CONSTITUTION.md)** — the founding document. The operationalization of the Manifesto. Required reading.
3. **This README** — repository orientation, architecture summary, branch model.
4. **[`LICENSE`](LICENSE)** — GNU AGPL v3 for code; CC-BY-SA (proposed) for literary content.

Deeper reading tracks, landing as follow-up PRs:

- `docs/adr/` — Architecture Decision Records. **ADR-005 (shell scripting language) blocks Stage 1.**
- `docs/studies/` — reference-project studies per [Constitution Article 22](docs/CONSTITUTION.md).

## Repository structure

```
omens/
├── README.md               ← you are here
├── LICENSE                 ← AGPL v3 (code) / CC-BY-SA proposed (literary content)
├── .gitignore
└── docs/
    ├── MANIFESTO.md        ← the why; upstream of everything else
    ├── CONSTITUTION.md     ← the binding commitments
    ├── adr/                ← Architecture Decision Records (ADR-005 blocks Stage 1)
    └── studies/            ← Stage 0 R&D synthesis + studies
```

## Branch model

| Branch | Role |
|---|---|
| `inception` | The nexus-event commit. Historical, never updated. |
| `brain/2.7.x.x` | **The main development branch.** All work merges here via PR. Branch-protected. |
| `@<user>/neuralpathway/*` | Per-contributor feature branches. Created via `git newthought <slug>`. |

Direct pushes to `brain/2.7.x.x` are blocked.

## Working on Omens

Five custom git aliases encode the contribution discipline:

```bash
git mainbrain             # checkout the brain branch
git newthought <slug>     # create a feature branch
git savethought "<label>" # stage-then-commit-then-push
git saveall "<label>"     # shortcut: git add . && git savethought
git cleanthoughts         # delete merged local branches
```

Standard contribution flow:

```bash
git mainbrain && git pull
git newthought <slug>
# edit...
git add <files>
git savethought "<label>"
gh pr create --base brain/2.7.x.x --title "type: what changed" --body "..."
```

One-time setup in a fresh clone:

```bash
git config user.brain brain/2.7.x.x
git config user.username <your-github-handle>
```

Per the [Constitution Article 20](docs/CONSTITUTION.md) hard rules:

- No force-pushes.
- No `--no-verify`.
- No launch-date framing in design decisions.
- No reflection-based serialization in persistence or on the network hot path.
- No forking Godot. Build nothing the ecosystem gives.
- No compulsion-tuned mechanics in design.
- No downloaded executable code (user-authored modes are data-only).
- No sacred-figure first-person speech (attributed source text only, for enumerated traditions).
- Hard rules enforced at CI and code review.

## Governance

- **Steward:** [@alchemisthomer](https://github.com/alchemisthomer). Final authority on the constitution, immutables, canon catalog, sacred-tradition enumeration, charity selection, and engine choice.
- **Guild:** The community of contributors. Eight tracks. See [Constitution Article 5](docs/CONSTITUTION.md).
- **Scholars:** present reality — the Steward is the reviewer (stop-gap); target state — tradition-expert Scholar required for each enumerated-tradition book.
- **Amendment process.** Before ratification, every article including Article 1 is fully amendable. After ratification: Articles 2–22 require Steward sign-off; [Article 1](docs/CONSTITUTION.md) is **not amendable**, only extensible; Article 23 (the Amendment Process itself) requires Steward sign-off plus a documented rationale.

## License

**Code: GNU AGPL v3.** Network-facing code discloses source.
**Literary content: Creative Commons (CC-BY-SA proposed; see Appendix B.I of the Constitution).**

Forks are welcome; closures are not. See [`LICENSE`](LICENSE).

The 7% tithe is immutable ([Constitution Article 1 §1.1.2](docs/CONSTITUTION.md)). The developer entity pledges 7% of gross receipts quarterly from its own funds to contracted charities; each Reader on a paying account is one equally-weighted vote in the aggregate direction. Free-tier-only accounts do not vote (anti-stuffing). The quarterly pledge ledger is published and audited.

## Related repositories

- [`github.com/Olympus-Foundation`](https://github.com/Olympus-Foundation) — the organization.
- [`github.com/Olympus-Foundation/grid`](https://github.com/Olympus-Foundation/grid) — Olympus-Grid.
- [`github.com/olympus-616/omens`](https://github.com/olympus-616/omens) — v1 Omens, preserved for reference.

---

> *Λόγος ↻ Λόγος*
>
> `Γένοιτο.`
<!-- deploy preview marker -->
