# ADR-006 — AgentBridge response contract

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks Stage 2 (post-kernel).
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer).

---

## Why this ADR exists

Constitution **Article 9** defines the `IAgentClient` surface used by every mode that reaches a live god. The ChatGPT external review (2026-12-03) identified a race:

> The current `IAgentClient` also needs a response contract. `StreamAsync` yields strings, while `GetLastProvenanceAsync` retrieves process-level "last" provenance. Concurrent requests could associate a response with the wrong provenance. Return provenance, citations, model/provider details, and safety status as part of each turn's result. Define structured stream events, cancellation behavior, output limits, and how a response is stopped or marked when safety checks fail.

The Constitution says *what* the client must guarantee (provenance, citations, safety). This ADR must say *how* the client exposes those guarantees as a per-turn response object — atomic to the turn, carrying its own metadata, immune to concurrent-request aliasing.

## Scope

- Define a structured per-turn response envelope: `turnId`, model, provider, provenance ledger reference, citation list, safety status, token/output budget state, cancellation state.
- Define stream event types (token, citation, safety-halt, provenance-attachment, end-of-turn) so provenance never travels on a separate channel from its turn.
- Define cancellation semantics: client-side cancel, server-side safety halt, timeout, each with a documented resulting response state.
- Define output-limit behavior (hard cap, soft cap, truncation marker).
- Deprecate `GetLastProvenanceAsync` in favor of per-turn envelope; mark as removed in the first implementation.

## Open questions

- Stream-event format: JSON lines, SSE, protobuf, or a Godot-signal surface?
- Citation shape: inline anchors with post-stream resolution, or structured metadata alongside the token stream?
- Safety-halt UX: partial response with a halt marker, or empty response + reason?
- How the envelope passes through `BYOK` and `Local endpoint` paths where the provider wire format differs — where the normalization happens.

## References

- Constitution Article 9 (The Agent Bridge)
- Constitution Article 4 §4.3 (god surfaces)
- Constitution Article 17 (child safety) — intersects on safety-halt
- ChatGPT external review 2026-12-03 — item #2

---

**End of ADR-006 stub.** Fill in after ADR-005 lands and before any mode calls a live god.
