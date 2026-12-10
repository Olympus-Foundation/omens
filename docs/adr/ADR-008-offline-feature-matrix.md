# ADR-008 — Offline feature matrix

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks Stage 2.
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer).

---

## Why this ADR exists

Constitution **Article 15** and **README §Offline** both promise offline-first operation. The ChatGPT external review (2026-12-03) identified the gap:

> The README says Omens works with no network, while the Constitution promises full offline operation across age brackets. Define which actions work offline: launching, reading, notes, local progress, and inventory are clear candidates. Purchases, server-authoritative wallet balances, live inference, account recovery, and syncing votes need separate rules. Also specify conflict resolution when two devices edit offline, how deletion syncs, and how a signed item can be revoked on a device that has been offline for weeks.

The Constitution says Omens *is* offline-first. This ADR must say *what works, what doesn't, and what happens when they collide*.

## Scope

- Produce a per-action offline-mode matrix with four columns:
  1. **Action** — launch, read a bundled book, write a local note, record progress, track inventory, mount a trophy, open satchel, call Athena live, BYOK call, local-endpoint call, open purchase, complete purchase, see wallet balance, cast vote, recover account, sync a prior session's notes, play a downloaded mode, update canon catalog, revoke a bundle.
  2. **Child / Teen / Adult** — availability per age bracket when offline.
  3. **Offline behavior** — exact user-visible outcome when the device has no network.
  4. **Reconciliation rule** — what happens when the device re-connects (conflict resolution, deletion sync, revocation propagation).
- Define the offline-queue — what gets queued for later sync (vote casts? purchases? note edits?).
- Define conflict resolution — last-write-wins? CRDT? Steward-signed rules per action class?
- Define deletion propagation — if a Reader deletes a book offline, and a signed revocation arrives later, what do they see?
- Define revocation latency bound — a mode flagged as unsafe must stop running on offline devices within N days of reconnection; define N.

## Open questions

- Which classes of action fall into the "cannot be done offline, but can be queued" bucket vs the "cannot be done at all offline" bucket?
- Deletion precedence: Reader's local delete vs Guild-signed un-publish — who wins and under what rule.
- Vote eligibility and timing (intersects with ADR-012 — pledge accounting): can a vote cast offline yesterday still count if it syncs today after the quarterly cutoff?

## References

- Constitution Article 15 (Offline-first)
- Constitution §3.4 (Child / Teen / Adult brackets)
- Constitution Article 12 §12.2 (one-Reader-one-vote; intersects on vote offline timing)
- ChatGPT external review 2026-12-03 — item #4

---

**End of ADR-008 stub.** Required before the first unlike mode ships (second mode in the ratification gate).
