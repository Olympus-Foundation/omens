# ADR-007 — Mode declarative language spec

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks downloaded-mode distribution (post-Stage 1).
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer).

---

## Why this ADR exists

Constitution **§7.8** forbids downloaded executable code — user-authored modes are data-only forever. The ChatGPT external review (2026-12-03) identified the gap:

> Prohibiting downloaded executable code is a valuable boundary. A declarative bundle can still cause harm if its event language permits unbounded loops, arbitrary expressions, network calls, or unrestricted access to shell services. Define a small, versioned language with typed actions, explicit capabilities, execution limits, and no arbitrary network access. A valid signature proves who signed a bundle; it does not prove the bundle is safe.

"Data-only" bounds the *delivery* mechanism (no scripts). This ADR must bound the *expressive* mechanism (what the declarative language can do).

## Scope

- Define the mode declarative language (MDL) grammar — versioned, typed, finite.
- Define the typed action vocabulary — what the shell exposes to modes (move, display, ask-mentor, record-trophy, etc.). Explicit capability list, not an open surface.
- Define execution limits — max events per frame, max total events per session, max state-tree depth, max text length per event.
- Define capability tokens — a mode declares which shell capabilities it needs; the shell grants only what's declared; unexpected calls fail closed.
- Define the network-access rule — modes CANNOT make arbitrary outbound requests. All network access flows through shell-provided god calls (AgentBridge, CanonCatalog, etc.) subject to capability tokens.
- Define termination and error semantics — a malformed event, a capability violation, or a runaway loop halts the mode gracefully and raises a ratification-blocking Scholar-review flag.

## Open questions

- Choose or design the grammar: lift Dialogic's event resource pattern? Define a JSON-schema'd event language? Adopt a Godot Resource subclass hierarchy?
- Where validation runs: build-time (mode signing), load-time (shell import), both?
- Execution-limit numbers — pick defaults and expose per-mode overrides under Scholar review.
- Capability enumeration — what's the minimum useful set for the Book Reader category? For a future chess mode? For an Atlas-built world?
- Signed-but-unsafe bundle revocation: how does the shell learn a previously-approved mode is now flagged?

## References

- Constitution §7.8 (Path C — data-only forever)
- Constitution §7.9 (mode distribution tiers)
- Constitution §7.7 (mode manifest shape)
- Constitution Article 20 §20.1 Hard Rule 7 (no downloaded executable code)
- ChatGPT external review 2026-12-03 — item #3
- `docs/studies/dialogic.md` — Resource-as-event pattern reference

---

**End of ADR-007 stub.** Required before any mode distribution tier beyond bundled .ipa.
