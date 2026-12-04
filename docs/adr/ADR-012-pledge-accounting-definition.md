# ADR-012 — Pledge accounting definition

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks ratification and the first quarterly pledge.
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer). Counsel review required. Independent audit review required before first pledge.

---

## Why this ADR exists

Constitution **Article 12** fixes the 7% pledge as Immutable 2 and the one-Reader-one-vote-among-paying-accounts rule (v0.3.2 errata). The ChatGPT external review (2026-12-03) identified the gap:

> The 7% commitment needs an accounting definition. "Gross receipts" must specify treatment of platform commissions, taxes, refunds, chargebacks, and timing. "One paying Reader, one vote" needs eligibility dates, vote cutoffs, tie/no-vote handling, and rules for account sharing or repeated purchases. The creator pool likewise needs a defined base and allocation method. The document correctly retires per-transaction display math, but quarterly accounting still needs exact, auditable rules.

The Constitution says *7% is the ratio* and *every paying Reader is one vote*. This ADR must say *what gross receipts means, when a vote is eligible, and how a tie is resolved*.

## Scope

### Pledge base — "gross receipts"

- Treatment of Apple/Google platform commissions: included in base, or excluded?
- Treatment of taxes collected: excluded (pass-through, not revenue).
- Treatment of refunds: deducted in the quarter they occur or the quarter of the original sale.
- Treatment of chargebacks: same rule as refunds; include dispute-pending holds.
- Treatment of in-kind value (promo codes, free grants): excluded from base.
- Timing — accrual basis vs cash basis.

### Pledge timing

- Quarter boundaries: calendar quarter, fiscal quarter, or defined window.
- Pledge payment latency: N days after quarter close.
- Public ledger publication cadence.

### Vote eligibility

- Eligibility threshold: at least one real-money transaction (not promo/free) on the Reader's Olympus-Grid account.
- Eligibility window: lifetime? rolling N months? per-quarter paid?
- Vote cutoff: when in the quarter votes close; when the next quarter's voting opens.
- One-account-one-vote enforcement: how account sharing is detected / handled; whether repeated purchases confer multiple votes (no — one Reader is one vote per quarter per real-money status).

### Allocation

- Multiple-cause direction: Readers can split vote? Or single choice per quarter?
- Tie resolution: proportional split by vote counts; rounding rule; minimum pledge per cause (to avoid dust).
- No-vote scenario: if a Reader doesn't cast a vote, their share routes to the aggregate per the prior quarter's distribution? To a default? To a Steward-signed fallback?
- Charity minimum: a cause receives a pledge only if it clears a floor (e.g., ≥N% of total votes) — else aggregates to the next-highest.

### Creator pool

- Share of pledge or of receipts? Which base?
- Allocation among contributors: by Scholar-accepted margin notes? By modes authored? By time-weighted contribution?
- Settlement cadence and audit trail.

## Open questions

- Audit scope: is the quarterly ledger independently audited? By whom? At what budget?
- Public-ledger granularity: aggregates only, or per-cause per-quarter? (Per-cause is clearer; aggregates protect negotiation posture with charities.)
- Dispute resolution: what happens if a named charity rejects the pledge or disputes the amount?
- Multi-jurisdictional tax treatment of the pledge itself (deductibility, reporting).

## References

- Constitution Immutable 2 (7% tithe)
- Constitution Article 12 (The Economic Covenant)
- Constitution §12.2 (one Reader, one vote among paying accounts; pay-to-vote fix)
- Constitution §12.7 (quarterly ledger publication)
- Constitution Article 13 (creator pool)
- Constitution Appendix B.C (state commercial co-venture laws)
- ChatGPT external review 2026-12-03 — pledge accounting item

---

**End of ADR-012 stub.** Required before the first quarterly pledge payment. Counsel review and audit review are prerequisites.
