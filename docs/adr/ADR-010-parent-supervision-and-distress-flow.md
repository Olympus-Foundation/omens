# ADR-010 — Parent supervision verification + distress-disclosure response flow

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks ratification.
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer). Counsel review required. Mental-health professional review required.

---

## Why this ADR exists

Constitution **Article 17** sets child-safety rules in principle — curated Margin Notes as default, live mentor off-by-default for children, out-of-band parental consent for exceptions. The ChatGPT external review (2026-12-03) identified two enforceability gaps:

> "Parent supervision" for a child's local BYOK endpoint is hard for software to verify. The out-of-band consent path needs a concrete, revocable authorization bound to the provider, session, data disclosure, and retention behavior.

> The safety rules around distress disclosures also need operational behavior: who receives a notice, what the system says when it cannot assess a situation, and what resources it offers. The current limits are good principles; they need expert-reviewed response flows.

Two distinct enforceability gaps; one ADR because they share the same enforceable-authorization pattern.

## Scope

### Part 1 — Parent supervision verification

- Define the shape of a parent-held authorization: which provider, which model, which data categories, which retention policy, which session window.
- Define revocation: how a parent revokes; how the shell confirms revocation propagated; what the child sees when a revoked path is invoked.
- Define evidence of supervision — what the shell can reasonably verify (device-side state, parent-account signature) vs what it cannot verify (whether a parent is actually watching).
- Define default-closed behavior — if the authorization is expired, ambiguous, or the parent account is unreachable, the live path is unavailable and curated Margin Notes serve.
- Define the UX for the "authored note, not a live entity" framing (ChatGPT item #6 mentor-nature-clear) — the child experience must make clear when a mentor response is pre-authored canon vs live inference.

### Part 2 — Distress-disclosure response flow

- Define detection scope — what categories of disclosure trigger the flow (self-harm, abuse, acute distress, other).
- Define response posture — what the system says when it cannot assess; what resources it offers; how it defers to professionals.
- Define notification — who (if anyone) receives a notice when a child triggers the flow; under what regulatory/consent conditions; with what latency.
- Define the standing-content fallback — a curated, mental-health-professional-reviewed response set that ships offline and always-available.
- Define audit — what gets logged, for how long, who can see it (Reader, parent, Scholar, Steward, none).
- Define the no-escalation-of-harm rule — the flow must never make the situation worse (e.g., no automatic parent notification if that could endanger the child).

## Open questions

- Which real-world crisis resources ship by default (jurisdiction-matching, age-appropriate, up-to-date).
- Whether the flow differs by age bracket (child / teen / adult) and how.
- How often professional review of the standing-content fallback is renewed.
- Whether any part of the flow phones home at all (tension with offline-first; tension with no-telemetry-without-consent).

## References

- Constitution Article 17 (child safety)
- Constitution §17.3a (out-of-band parental consent)
- Constitution §11.9 (Margin Notes — mentor as authored content)
- Constitution Appendix B.N (out-of-band parental consent method — counsel to pick)
- ChatGPT external review 2026-12-03 — item #6

---

**End of ADR-010 stub.** Required before ratification. Mental-health professional review is not optional.
