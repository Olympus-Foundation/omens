# ADR-013 — Sovereignty boundary

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks Stage 2.
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer).

---

## Why this ADR exists

Constitution **Article 15** describes Omens as sovereign-by-construction with Olympus-Grid as a bounded upstream dependency. The ChatGPT external review (2026-12-03) identified the tension:

> Reader control, offline access, and provider choice are meaningful sovereignty goals. The same docs make Olympus-Grid, described as Salesforce-backed, the identity and economy substrate. Define the boundary plainly: which data, keys, and functions remain portable if Grid is unavailable, and what a self-hosted or migration path would require. "Bounded dependency" is credible; "sovereign by construction" needs that boundary beside it.

The Constitution asserts the boundary exists. This ADR must *draw* the boundary.

## Scope

A matrix with three columns:

| Concern | If Olympus-Grid is **up** | If Olympus-Grid is **down** (or the Reader has migrated) |
|---|---|---|
| Launch Omens | via standard auth | ... |
| Read a bundled book | ... | works fully offline |
| Write margin notes locally | ... | works fully offline |
| Record progress / trophies | ... | works fully offline |
| Call Athena live | ... | works via BYOK or local-endpoint |
| Purchase a new book | ... | queued? refused? |
| See wallet balance | ... | last-known-cached; refused for live transactions |
| Cast a cause vote | ... | queued? refused? |
| Recover account | ... | **blocked** (identity substrate is the one thing that genuinely needs the substrate) |
| Sync progress across devices | ... | blocked until reconnect |
| Receive a canon catalog update | ... | works via alt distribution (direct download, sideload) |
| Receive a revocation | ... | works via alt distribution; stale-revocation rule applies (ADR-011) |

Plus: what a **migration** from Olympus-Grid to a hypothetical successor substrate would require, and what data/key/function portability the shell guarantees.

## Open questions

- Portability format — is there a standard "export your Reader" format that a successor substrate could import?
- Identity portability specifically — can a Reader's identity move off Olympus-Grid, or is the substrate a hard fork point?
- Self-hosted alternative — is a Reader-hosted or community-hosted substrate contemplated? If so, what API surface do they implement?
- Boundary enforcement — how does the shell *prevent* an Olympus-Grid-up state from accidentally reducing offline capability? (e.g., a server-authoritative check creeping into a flow that should work offline.)
- Readership rights — does a Reader have the right to a full data export at any time, formatted for portability? (Overlaps with ADR-009.)

## References

- Constitution Article 15 (Sovereignty and the substrate)
- Constitution §15.3 (Olympus-Grid as bounded upstream dependency)
- Constitution Immutable 13 (sovereignty-with-bounded-upstream)
- Constitution Article 14 (data rights and portability)
- ADR-008 (Offline feature matrix — intersects heavily)
- ADR-009 (Reader identity lifecycle — identity portability lives here)
- ChatGPT external review 2026-12-03 — sovereignty tension

---

**End of ADR-013 stub.** Required before the first unlike mode ships (second mode in the ratification gate).
