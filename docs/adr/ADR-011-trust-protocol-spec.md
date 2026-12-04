# ADR-011 — Trust protocol spec

- **Status:** Proposed — opened by ChatGPT external review 2026-12-03. Blocks Stage 2.
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer). Independent cryptographic review recommended.

---

## Why this ADR exists

Constitution **Article 16** requires signed content, key rotation, pre-committed rotation keys, and sealed Cosmos-Logos envelopes. The ChatGPT external review (2026-12-03) identified the gap:

> The Constitution requires signed content, key rotation, and sealed Cosmos-Logos envelopes. It still needs a protocol spec covering canonicalization, key IDs and purposes, replay protection, expiry, request idempotency, revocation, offline verification, and recovery from a compromised client release. "Every piece of content is signed" is a strong start; the threat model and verification behavior determine what that signature means.

The Constitution says *what* must be cryptographically protected. This ADR must write the *protocol* that makes those protections concrete — and a threat model that defines what the signatures mean.

## Scope

- **Threat model** — what the trust system defends against, in order of priority: (a) a compromised god server, (b) a compromised client build, (c) network-level adversary, (d) a malicious mode author, (e) a compromised root key.
- **Canonicalization** — every signed object has one and only one byte-stream representation. Spec the JSON canonicalization scheme (RFC 8785 JCS, or a documented subset).
- **Key IDs and purposes** — every key has an ID, a purpose (signing canon, signing a mode bundle, sealing an envelope, verifying a specific god), and a validity window. Multi-purpose keys are forbidden.
- **Replay protection** — nonces, timestamps, and request-ID windows for live calls; monotonic version counters for signed content.
- **Expiry** — every signature carries an expiry; every cert carries an expiry; every envelope key carries an expiry. No indefinite trust.
- **Request idempotency** — write operations (vote cast, note submit, purchase) use client-provided idempotency keys; duplicate submissions are detected without side effects.
- **Revocation** — a revocation list signed by the root key; its latest version shipped in the shell binary and updated on reconnect; stale-revocation-list behavior defined (fail closed after N days).
- **Offline verification** — the shell can verify all signed content against a snapshot of trust state frozen at build time; content signed after that snapshot verifies against the client's most recent reconnect state.
- **Recovery from a compromised client release** — the pre-committed next root key signs a kill-switch update; shell binaries older than the kill-switch version refuse to start.
- **Key custody and succession** — intersects with Appendix B.G (sealed succession amendment).

## Open questions

- Signature algorithm — Ed25519 throughout, or hybrid with post-quantum readiness?
- Envelope scheme — stick with X25519 sealed box (NaCl `crypto_box_seal`) or move to HPKE (RFC 9180)?
- Canonicalization — RFC 8785 JCS is standard but not universal. Lift-and-adopt or spec our own subset?
- Revocation-list distribution — shipped in the shell binary and refreshed on reconnect, or a separate signed update channel?
- Client kill-switch — who holds the kill-switch key, how is it protected, how is use audited?

## References

- Constitution Article 16 (The Trust Protocol — cryptography)
- Constitution §5.6, §16.2, §16.5 (pre-committed root key rotation)
- Constitution Immutable 15 (root-key rotation + succession)
- Constitution Appendix B.G (succession named candidates and protocol)
- ChatGPT external review 2026-12-03 — item #7

---

**End of ADR-011 stub.** Independent cryptographic review is a prerequisite for ratification.
