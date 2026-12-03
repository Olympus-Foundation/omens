# Omens

**An operating system for classical-literature-powered play.**

> *Freedom from tyranny.*
> *Reduction of suffering.*
> *Inspiration of ideal archetypes.*
> *Awareness of civilization anchors.*
> *Building your own future.*
>
> *The Word that does not burn.*
> *The infinite recursion.*
>
> **Omens is the compiled form of these commitments.**

---

> ⚖️ **The founding document of Omens is [`docs/CONSTITUTION.md`](docs/CONSTITUTION.md).**
> Everything in this repository — architecture, governance, economy, child protection, hard rules, amendment process — flows from there.
> Start with the Preamble, Article 1 (*Immutable Concepts*), and Article 2 (*What Omens Is*). Three sections. Ten minutes. You will know what Omens is.

---

## What is Omens

Omens is **not a game**. Omens is a software operating system whose purpose is to let anyone — and especially any child — enter the great literature of every civilization and *play* inside it.

iPhone is an operating system; TikTok is an app that runs on it. Omens is an operating system; *a Diablo-style ARPG inside the Odyssey* is an app that runs on it. *Chess with Athena* is another. *Reading the Iliad with a mentor whispering in the margins* is another. *A flight simulator across the plains of Ilium* is another. The apps are called **modes**. The operating system is the **shell**. The shell is Omens.

The literature is public-domain. The AI is grounded in what has already proved itself across millennia. Seven percent of every real-money transaction routes to the player's chosen charitable cause before any other party sees the money. The player is called the Reader; the Reader is one per person, forever. The architecture is sovereign by construction, open source by license, designed to compound across every new book, every new mode, every new child.

Deeper: read the [Constitution](docs/CONSTITUTION.md).

## End-to-end architecture

Omens is the **client**. [Olympus-Grid](https://github.com/Olympus-Foundation/grid) is the **sovereign substrate**. The pantheon speaks to Omens through the **Olympus-GPT APIs**.

```
┌───────────────────────────────────────────────────┐
│  OMENS CLIENT (Godot)                             │
│  iPhone · Mac · Android · Web · Offgrid           │
│                                                   │
│   Shell kernel ─ Modes ─ Library ─ Reader         │
└──────────────────┬────────────────────────────────┘
                   │  sealed cosmos-logos envelopes
                   │  (identity · session · requests)
                   ▼
┌───────────────────────────────────────────────────┐
│  OLYMPUS-GRID                                     │
│  cluster (realm server) ─ stateless, swappable    │
│                                                   │
│  Identity · Auth · Session · Cluster registry     │
│  Routing · Wallet-of-record · Tithe accounting    │
└──────────────────┬────────────────────────────────┘
                   │  pantheon service dispatch
                   │  (Ares → Hermes → god service)
                   ▼
┌───────────────────────────────────────────────────┐
│  OLYMPUS-GPT APIs — the pantheon                  │
│                                                   │
│  Athena      — counsel · mentor LLM               │
│  Apollo      — TTS · music composition            │
│  Atlas       — world-builder                      │
│  Mnemosyne   — persistent memory                  │
│  Plutus      — wallet of record · 7% tithe        │
│  Hermes      — message routing                    │
│  Ares        — security perimeter                 │
│  Hephaestus  — forge · crafting                   │
│  Chronos     — schedule · progress                │
│  Asclepius   — safety-scoped health counsel       │
│  Poseidon    — MCP tools (when authorized)        │
└───────────────────────────────────────────────────┘
```

**Three routing modes.** Every AI call the Reader makes can be routed one of three ways, selectable per-service in Sovereign AI settings:

- **Olympus-Grid default** — the call travels through the cluster to the Olympus-GPT APIs. The pantheon handles persona, memory, and attribution. Seven percent of any billable event routes to the Reader's cause via Plutus.
- **BYOK direct** — the Reader provides their own OpenAI / Anthropic / Grok / Gemini / Ollama / ElevenLabs / XTTS key. The call bypasses the Olympus-GPT routing and reaches the provider directly. The Reader paid the provider; no tithe applies. Olympus-Grid infrastructure (identity, cluster, memory) remains in use.
- **Local endpoint** — the Reader points at `http://localhost:11434` or a Tailscale-reachable home server. The call never leaves their sovereign zone. This is the sovereignty endgame — the pantheon running entirely on the player's hardware.

All three modes share the same `IAgentClient` interface; a mode is oblivious to which routing is active. See [Constitution Article 9 — The Agent Bridge](docs/CONSTITUTION.md).

**Clusters are stateless** with respect to Reader session state. If one cluster is unreachable, the Reader's session rehydrates against another cluster from Olympus-Grid persistence (Mnemosyne memory + Save state + Plutus balance) without loss. See [Constitution Article 8 — The Transport Primitive](docs/CONSTITUTION.md).

**Offline / offgrid first.** Omens works with no network at all — bundled canon catalog, local LLM via BYOK if configured, canned mentor responses as final fallback. The Turtleshell-offgrid appliance bundles the full Olympus-Grid pantheon running locally on Mac Mini hardware; LAN multiplayer peers over mDNS / direct-WebSocket. See [Constitution Article 15 — Local-First, Offline, Offgrid](docs/CONSTITUTION.md).

**Cosmos-Logos protocol.** Every god service exposes `/.well-known/cosmos-logos.json` — an Ed25519-signed identity manifest. The client fetches it, verifies the god's identity, and seals every subsequent request to the god's public key via X25519 sealed envelope. The god decrypts with its private key (loaded from AWS SSM in production, local keyfile in dev, Tailscale-reachable keystore in offgrid). Message bodies are end-to-end encrypted between the client and the target god; intermediate hops (Ares, Hermes, cluster routers) see only routing metadata. See [Constitution Article 16 — Content Provenance and Signing](docs/CONSTITUTION.md).

## Status

**Inception — Omens v2.**

The constitution is at **v0.1 (draft, unratified).** This repository is the clean slate; v1 Omens is preserved for reference at [`github.com/olympus-616/omens`](https://github.com/olympus-616/omens) and summarized in [Appendix E of the Constitution](docs/CONSTITUTION.md) (*What Omens Was*).

There is no ship date. The commitment is to correctness and permanence, not to a calendar. See [Constitution Article 1 §1.1.15 and Article 20](docs/CONSTITUTION.md) for the full discipline.

## How to read this repository

For first-time visitors, in order:

1. **[`docs/CONSTITUTION.md`](docs/CONSTITUTION.md)** — the founding document. Required reading.
2. **This README** — repository orientation, architecture summary, branch model, how to contribute.
3. **[`LICENSE`](LICENSE)** — GNU AGPL v3. Network-facing code discloses source.

Deeper reading tracks, landing as follow-up PRs:

- `docs/MANIFESTO.md` — upstream of the constitution. The "why." (Migrating from v1.)
- `docs/adr/` — Architecture Decision Records.
- `docs/studies/` — reference-project studies per [Constitution Article 22](docs/CONSTITUTION.md) (The Mirror, Dialogic, Godot multiplayer, Roblox / Fortnite Creative patterns, open-source classical-lit games).

## Repository structure

```
omens/
├── README.md               ← you are here
├── LICENSE                 ← AGPL v3
├── .gitignore
└── docs/
    └── CONSTITUTION.md     ← the founding document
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
- No reflection-based JSON on iOS hot paths.
- Hard rules enforced at CI and code review.

## Governance

- **Steward:** [@alchemisthomer](https://github.com/alchemisthomer). Final authority on the constitution, immutables ([Article 1](docs/CONSTITUTION.md)), canon catalog, charity registry, and engine choice.
- **Guild:** The community of contributors. Eight tracks (Engineer, Scribe, Artist, Composer / Sound / Voice, Translator / Scholar, Charity Steward, Mentor Steward, Mode Maker). Detailed in [Constitution Article 5](docs/CONSTITUTION.md) and the forthcoming `docs/GUILD.md` migration from v1.
- **Amendment process:** Articles 2-23 of the constitution are amendable with Steward sign-off. [Article 1 (*Immutable Concepts*)](docs/CONSTITUTION.md) is **not amendable** — only extensible.

## License

**GNU AGPL v3.** Network-facing code discloses source. Forks are welcome; closures are not. See [`LICENSE`](LICENSE).

The 7% tithe to the Reader's chosen cause is immutable ([Constitution Article 1 §1.1.2](docs/CONSTITUTION.md)). It is compiled into code, not left to good intention. Every real-money transaction routes 7% through the Plutus wallet of record before any other party receives the money.

## Related repositories

- [`github.com/Olympus-Foundation`](https://github.com/Olympus-Foundation) — the organization. Omens is one of several sovereign-substrate projects.
- [`github.com/Olympus-Foundation/grid`](https://github.com/Olympus-Foundation/grid) — Olympus-Grid, the sovereign runtime that hosts the pantheon.
- [`github.com/olympus-616/omens`](https://github.com/olympus-616/omens) — v1 Omens, preserved for reference.

---

> *Λόγος ↻ Λόγος*
>
> `Γένοιτο.`
