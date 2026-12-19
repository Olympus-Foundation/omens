# ADR-015 — Node trust: the Olympus-Grid node handshake

- **Status:** Proposed — for the Steward's acceptance in review.
- **Date opened:** 2026-12-08
- **Deciders:** Steward (G. W. Homer / @alchemisthomer).
- **Scope:** How Omens decides whether an Olympus-Grid node is genuine. This ADR settles that one question and nothing more. It does **not** close ADR-011, which still governs content signing, envelope sealing, revocation lists and client kill switches.

---

## Context

Before a Reader signs in anywhere, Omens must be able to ask a node "who are you, what code are you, and can you prove it?" and check the answer against something the node cannot forge. ADR-011 (trust protocol) is still Proposed and marked as blocking Stage 2. Omens' first trust code lands before ADR-011 is decided, and the Constitution puts ADRs above code, so this ADR records exactly what that code decides.

In this release Omens **validates the handshake only**. It does not sign in, holds no token, and writes no ledger row.

## What is decided

### 1. Trust comes from a signed manifest, never from the endpoint

- The Foundation publishes one **canonical manifest**: the list of its nodes, each with its endpoint, its signing keys, its enforcement mode and its default cluster, and the digest of the code those nodes are deployed from.
- The manifest is signed by the Foundation's **root key**. Only the root key's public half ever leaves its holder.
- **Every Omens build carries the root public key inside the build** (`trust/cosmos-logos.root.pem`). Omens never takes a root key from the network.
- An endpoint the manifest does not list is refused (`not-published`). There is no trust on first use, no local pin, and no prompt that offers either.

### 2. Algorithm and format

- **RSA-4096 with RSASSA-PKCS1-v1_5 over SHA-256**, for the root signature and for node proofs. Ed25519 is not used for nodes: a node's signing key is an RSA certificate, and RSA is the primitive Godot's `Crypto` class verifies. Verified on Godot 4.7.2 (Windows): a `PUBLIC KEY` PEM loads, an OpenSSL RSA-4096 SHA-256 signature verifies, a one-bit change is rejected.
- **No canonicalization.** The signature covers the manifest's exact bytes. The client receives one **signed envelope** (`cosmos-logos.signed.json`) holding the base64 of those bytes, the base64 signature, and the root fingerprint. It verifies the signature over the decoded bytes and only then parses them. Line endings and JSON formatting cannot affect the result.
- Fingerprints are `SHA256:` + base64 of the SHA-256 of the DER: the certificate for node keys, the public key for the root. Omens computes them from the PEM text it was given.

### 3. The handshake

Four steps, each visible on demand:

1. **Source**: obtain a signed envelope and verify it under the built-in root key. Validate the manifest against its schema. Refuse a serial lower than the highest this device has verified.
2. **Listing**: find the node whose endpoint equals the base URL, both in one canonical form (lowercase scheme and host, ASCII host, no default port, no trailing dot, path prefix kept, no trailing slash).
3. **Manifest**: fetch the node's own manifest (5 s timeout, no credentials, no custom headers). Its endpoint, its key (recomputed from its certificate) and its code digest must match what the signed manifest lists.
4. **Proof**: send a fresh 32-byte challenge. The node signs a fixed frame that binds its endpoint, its key fingerprint and the hash of the challenge. Omens verifies that signature under the key **the signed manifest** publishes for that fingerprint, not under a key the node served.

Verdicts: **green** `verified`; **amber** in flight, `code-unverifiable` (§6), `unverifiable-no-key`, `unverifiable-no-proof`; **red** for everything else, each with its reason. Redirects are refused. TLS, revocation and signature checks are never switched off.

### 4. Where the envelope comes from

- In order of preference, a **fresh** copy from the node itself or from one public address operated by the Foundation; then the last copy this device verified; then the copy shipped in the build. A verdict that rests on a copy that is not fresh says so, and reports PARTIAL.
- Every copy is verified again each time it is used.
- At build time the export takes the newest envelope it can verify under the committed root key, never one with a lower serial than the committed copy, and logs which one it shipped.

### 5. Randomness

The challenge's bytes come from `Crypto.generate_random_bytes()`, at one call site. They never come from `RngService`, whose streams are seeded and replayable by design. Constitution Hard Rule 4 is clarified accordingly (Appendix D, 0.3.2 erratum of 2026-12-08).

### 6. Developer builds only: preview and test roots

- A developer may paste an unsigned list of scratch nodes into the harness for one session (`verified-preview`, always marked, never persisted, never fetched from a network).
- **Developer presets** (amended 2026-12-18, the Steward's ruling). A preview file may also be committed under `dev_only/presets/`. Each node it lists is offered as a choice, `<label> · developer preset`, and runs exactly as a pasted preview would:
  - it ends `verified-preview`, always marked, never counting for a gate;
  - it never touches the serial floor or the cached copy;
  - wherever the signed manifest lists the same endpoint, the signed manifest alone decides.
  - **Code is not pinned** (amended 2026-12-19, the Steward's ruling). An unsigned listing, pasted or preset, never vouches for code. Step 3 observes the node's code digest as `code-unverifiable` (amber) and the run goes on, so the key and the proof still decide. A code mismatch stays red only against a root-signed source. This matches the Agent's observe mode.
  - A preset's keys and certificate come from a published source named beside it, with its commit and git blob (the first is grid's `cosmos-logos.json`). They are never taken from the node's endpoint. A preset is refreshed by copying that source unchanged, never by editing it.
  - This is not a pin store and not trust on first use: nothing is learned from a node, and nothing a node says is kept.
- Unit tests generate a throw-away **test root** to sign test manifests.
- Both live in a folder that the release export presets leave out. The harness loads that folder only if it is present. CI lists the release pack and fails if the folder appears. **A release build contains no preview code and no test root.**

### 7. Observation, not narration

Each handshake logs its business events (`omens.identity.node.*`: the steps and the verdict). Opening the harness or pressing Run logs nothing (CLAUDE.md: the log is for the system, not for the tools that observe it).

## Departures from ADR-011's scope, named

ADR-011's scope sets goals this decision does not meet. Each departure is deliberate and limited to node trust:

- **No expiry on the manifest.** ADR-011 asks for "no indefinite trust". Here a rising **serial** and the shipped floor stand in for an expiry. An expiry would turn one missed signing into an outage. A freshness rule is a follow-up once signing is routine.
- **One node key, two uses.** ADR-011 forbids multi-purpose keys. A node's key signs both its tokens and its proofs. The proof is a fixed, prefixed frame that can never be a token's signing input, and the node signs nothing else a caller supplies.
- **No canonicalization scheme.** Exact bytes inside an envelope replace RFC 8785.
- **Root-key rotation and succession are not specified here.** They remain ADR-011's and the Constitution's (§5.6, §16.5, Immutable 15).

## Constitution touchpoints

- **Article 17, "no third-party data flows".** Omens reads only the node and a public address operated by the Foundation. It never reads a third-party host such as GitHub. A public address that a third party operates would not satisfy this ADR.
- **Hard Rule 4**: clarified (§5 above).
- **§6.1 `IdentityNodes`**: this ADR is its trust model. The node list comes from the verified manifest plus a custom URL, and, in developer builds only, the developer presets (§6). There is no pin store.

## Consequences

- Omens can tell a Foundation node from a look-alike without any account, token or third-party call.
- Every Omens build after a signed manifest change can ship that change without a commit to this repo.
- Changing the root key means shipping new builds. That is accepted until ADR-011 settles rotation.
- Omens sign-in, ledger rows and serving the envelope from Omens' own origin are later work.
