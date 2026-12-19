# Developer presets (ADR-015 §6)

Developer builds only. Release export presets leave `dev_only/` out, and CI
(`.github/scripts/check-release-pack.py`) fails a release pack that contains it.

A preset is a preview file kept in the repo instead of pasted into the harness.
Each node it lists is offered in the "Olympus-Grid Node" capability as
`<label> · developer preset`. A preset runs as an unsigned preview:
- Its result is `verified-preview`, never `verified`.
- It is always marked, and it never counts for a gate.
- It never touches the serial floor or the cached copy.

Wherever a signed manifest lists the same endpoint, the signed manifest alone
decides.

A preset's keys, certificate and digest come from a published source and are
named below. They are never taken from the node's endpoint.

| File | Node | Default cluster | Source | Git blob |
|---|---|---|---|---|
| `beta.cosmos-logos.json` | `https://beta.olympus-grid.com` (Beta, `OG_Signing_Key`, `SHA256:eFfMhkrVVS1+StbQexlZPPyr0sTVJ3nyrq+OlcrpQ5o=`) | `https://beta.olympus-gpt.ai` (Cluster__c CL-00001) | grid `cosmos-logos.json` at `9093aaca470b` (grid #18) | `414764332e3ca81e573e55e64bacaec464a97188` |

Checking a preset against its source: `git hash-object <file>` must print the
blob id above, which is the blob of the source file at that commit.

The file's `code.digest` is not used: an unsigned listing names no code
(ADR-015 §6), so a deploy that moves the node's code leaves the preset valid and
the handshake shows step 3 `code-unverifiable` (amber).

To refresh, copy the source file unchanged and update its row here. Do this
when grid rotates the node's key; the handshake then ends `key-mismatch`.
