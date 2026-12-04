# ADR-009 — Reader identity lifecycle

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks Stage 2.
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer). Counsel review required for the minor-rights portions.

---

## Why this ADR exists

Constitution **Article 3** defines the Reader as one person; one Olympus-Grid identity equals one Reader. Child profiles are local profiles under an adult Olympus-Grid account. The ChatGPT external review (2026-12-03) identified the gap:

> Define whether a child profile has a stable Reader ID, how it moves to another device, what happens if the parent account is deleted or separated, and how export and erasure work for a child's local and synced data. This also affects the one-vote pledge rule and attribution for child-created work.

The Constitution establishes the Reader as a *principle*. This ADR must establish the Reader as a *lifecycle* with explicit transitions.

## Scope

- Define the Reader ID shape for child profiles — stable across devices under the parent account? Deterministic from parent ID + local nonce? Issued by Olympus-Grid at profile creation?
- Define cross-device move — how a child profile moves from one device to another under the same parent account.
- Define parent account deletion — what happens to child profiles, their local data, their synced data, their attributed Margin Note contributions.
- Define parent account separation / custody transfer — when a child migrates from one parent account to another; what consent is required; what travels and what resets.
- Define export — what a child's data export contains, how a parent initiates it, what format it produces.
- Define erasure — what "erase child data" removes, what it retains for legal/audit reasons (if any), how long any retention lasts.
- Define attribution for child-authored content — if a child contributes a margin note draft that is eventually signed into canon, how is the contribution recorded; can the attribution be preserved after erasure (anonymization path)?
- Define vote eligibility consequence — child profiles do not vote directly (§12.2); the parent's one vote represents the household. Confirm this is correct under age-of-majority transition.

## Open questions

- Child aging into teen bracket — does the Reader ID migrate, split, carry forward unchanged?
- Child aging into adult bracket — do they get their own Olympus-Grid identity, and what happens to the parent-linked history?
- Deceased account policy — not in scope today, but flagged for counsel.
- Jurisdictional variation on child data rights (COPPA §312.5, GDPR-K, state laws) — counsel to enumerate the jurisdictional matrix.

## References

- Constitution Article 3 (The Reader)
- Constitution §3.4 (Child / Teen / Adult brackets)
- Constitution §3.7 (one Reader, one vote among paying accounts)
- Constitution Article 17 (child safety)
- Constitution Appendix B.N (out-of-band parental consent — upstream)
- Constitution Appendix B.K (accrual-as-obligation for minors)
- ChatGPT external review 2026-12-03 — item #5

---

**End of ADR-009 stub.** Required before any child profile is created on a shipped build.
