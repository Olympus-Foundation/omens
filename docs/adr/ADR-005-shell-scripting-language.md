# ADR-005 — Shell Scripting Language

- **Status:** **Accepted — GDScript. Decided 2026-12-04 by the Steward (delegated to Claude; commit `<see trailer>`).** Stage 1 unblocked.
- **Date opened:** 2026-12-03
- **Date decided:** 2026-12-04
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer). Steward delegated the call explicitly on 2026-12-04 after reading the full canvas and the v1 retrospective.
- **Supersedes:** Nothing. v1 Omens was built in C# via Godot Mono; Article 21 §21.2 holds the v1 integration libraries as "reference only" and §21.3 throws the v1 scenes. This ADR makes the forward choice, not a supersession.

---

## What was decided

**GDScript is the shell scripting language. Bundled canonical modes are GDScript. Downloaded modes remain data-only per Constitution §7.8.**

**GDExtension** is reserved for narrow native supplements where Godot's built-in surfaces are insufficient:
- Cosmos-logos envelope sealing (libsodium bindings for X25519 `crypto_box_seal`, if Godot's `Crypto` class cannot be made to carry it — resolved in ADR-011).
- Any performance-critical path identified during Stage 1+ that profiles outside the GDScript budget.

The v1 C# integration libraries (`integration/csharp/Omens.Integration.*`) are **retained as reference** for the contracts they encode (cosmos-logos envelope shape, Plutus API, Olympus-Grid REST surface) but **are not migrated as code**. v2 re-implements those contracts in GDScript from spec.

**Options rejected:** C# (Option A), Hybrid shell-in-C#-modes-in-GDScript (Option C). Rationale for rejection is in the "Why GDScript won" section below; the full comparison surface is preserved in the git history at commit `25c9c1a`.

---

## Why GDScript won

Six reasons, in descending order of weight.

### 1. iOS runtime pack loading supports GDScript only

Apple + Godot together make this a platform fact, not a preference. `ProjectSettings.load_resource_pack()` on iOS loads GDScript scripts embedded in `.pck` files; compiled C# cannot be loaded from a downloaded `.pck` on iOS.

Why that matters even though Constitution §7.8 forecloses *downloaded* script code forever: it bounds what *bundled canonical modes* can share with the shell. A C# shell talking to any future bundled-second-mode-via-pack-swap pattern would have a permanent language seam at the kernel loader interface. A GDScript shell shares the runtime path.

### 2. Godot 4.6 does not ship C# to the web

Omens's architecture diagram (README) and Constitution §2.1 both name **web** as a shipping surface. C# forecloses that target on Godot 4.6. GDScript ships to web first-class. Choosing C# would have quietly dropped web off the roadmap without acknowledging it — exactly the pattern v1's ADR-002 fell into when it listed ".NET tooling has rougher edges" without enumerating what the edges were.

### 3. The ecosystem Omens leans on is GDScript-first

Constitution **Hard Rule 19** (*build nothing the ecosystem gives*) obligates us to lean on the Godot plugin ecosystem. The references we lean on hardest are:

- **Dialogic** — plugin pattern Article 6 lifts for the shell kernel. GDScript-only.
- **The Mirror** — closest platform-platform precedent. 100% GDScript (and Jolt C++ via GDExtension — no C# in sight).
- **Godot Steering AI, Spine Godot, gdUnit4** — all GDScript-first.

C# plugins exist. They are not what the ecosystem defaults to, and interop glue between a C# shell and a GDScript plugin is a per-plugin cost.

### 4. Every iOS scar v1 debugged was C#-specific

From the v1 retrospective (preserved in the Appendix of the pre-decision canvas; verifiable in `olympus-616/omens/CLAUDE.md`):

- Reflection-based JSON on .NET 8 AOT (Hard Rule 1 origin)
- `[DllImport("__Internal")]` fragility requiring `ModuleInitializer` resolver
- `JsonContent.Create()` default chunked encoding (Hard Rule 2 origin)
- `IPHONEOS_DEPLOYMENT_TARGET` bumps for StoreKit 2
- Cold-start latency from .NET AOT + Mono on iOS

Not debugging these again in v2 preserves weeks of engineering time. GDScript's `JSON.stringify` / `JSON.parse_string` + `HTTPRequest.request(url, headers, METHOD, body)` + stock Godot native bridges have none of these failure modes.

### 5. The v1 strategic argument for C# is retired

v1's ADR-002 rested on one load-bearing argument: the shared `integration/csharp/` library consumed across engines. Article 21 §21.2 demotes that library to "reference only." The 883 LOC of actually-shipped integration code is not being lifted. The bet C# was chosen for no longer applies.

### 6. Steward's v1 C# fluency is real but not load-bearing

Article 21 threw the 68k LOC where that fluency applied. Protocol knowledge (cosmos-logos envelope shape, Plutus API, Olympus-Grid REST surface) transfers to any language — it lives in specs, not in code. The game-code muscle the v1 experience built does not carry across the clean-slate rewrite the Constitution has already committed to.

---

## Costs of this decision (accepted)

The costs are real and named here so they are not re-litigated:

1. **Rider / Visual Studio tooling not available for shell code.** Godot's built-in editor debugger is improving but not peer with Rider. Accepted.
2. **NuGet ecosystem not available.** Compensated by Hard Rule 19 (default to Godot plugins) and GDExtension for narrow native needs.
3. **Gradual typing instead of compiler-enforced.** Mitigated by project convention (next section).
4. **Steward's existing C# muscle doesn't transfer directly.** New GDScript fluency required. Real cognitive cost at a solo-Steward scale.
5. **`async`/`await` without the full `Task<T>` + `CancellationToken` type-system.** The cancellation discipline (Hard Rule 3 pattern) is hand-rolled using `Callable` + timer idioms. Spec in the next section.

---

## Resolution of Constitution Article 20 Hard Rules 1–5 (now specific for GDScript)

Constitution Article 20 §20.1 Rules 1–5 were language-neutral pending this ADR. They are now specific.

### Rule 1 (consolidated with former Rule 5) — No reflection-based serialization

- **Forbidden:** `inst_to_dict()`, `str_to_var()`, and any dynamic property-walking for persistence or on the network hot path.
- **Required:** `JSON.stringify(dict)` for writes; `JSON.parse_string(text)` for reads. Each `dict` is assembled explicitly in code, not walked by reflection.
- **CI check:** grep for `inst_to_dict` / `str_to_var` in `addons/omens/**/*.gd`; non-test occurrences fail the build.

### Rule 2 — Network request bodies use explicit Content-Length

- **Required:** `HTTPRequest.request(url, headers, HTTPClient.METHOD_POST, body)` with `body` as a UTF-8 `PackedByteArray`. Headers must include explicit `Content-Type: application/json; charset=utf-8` and `Content-Length: <bytes>`. No chunked encoding.

### Rule 3 — No cached JWTs at construction

- **Forbidden:** passing a JWT string into a client constructor.
- **Required:** pass a `Callable` returning a fresh access token when invoked:
  ```gdscript
  var client := AgentClient.new(
      Callable(AuthSession, "ensure_fresh_access_token")
  )
  ```

### Rule 4 — No direct `randi()` / `randf()` outside `RngService`

- **Forbidden:** `randi()`, `randf()`, `randf_range()`, `RandomNumberGenerator.new()` outside `scripts/rng/`.
- **Required:** `RngService.stream("name").randi()`.

### Rule 5 — Retired (merged into Rule 1 per v0.3.2 collapse).

---

## Project conventions (binding from this decision forward)

Codified more fully in `docs/gdscript-style.md` (lands with Stage 1 scaffolding):

1. **Static type annotations are required on all public API surfaces.** `func load_mode(mode_id: String, context: ModeContext) -> void:` not `func load_mode(mode_id, context):`. Private helpers (underscore-prefixed) may infer.
2. **gdUnit4 is the testing framework.** Tests in `tests/unit/`, mirrored to source hierarchy. CI runs `godot --headless` runner.
3. **Autoloads for session-scoped state.** Pattern from v1 preserved; the specific autoload inventory lands with Stage 1 scaffolding.
4. **Signals named in past tense** (`inventory_changed`, `mode_loaded`). Dialogic convention.
5. **Private methods underscore-prefixed.** Dialogic convention.
6. **One `class_name` per file** matching the filename. Dialogic convention.

---

## Consequences

### Positive

- iOS compatibility across the stack; one runtime path for shell + bundled modes + any future canonical downloadable mode.
- Web export unblocked. Omens remains on all stated platforms.
- Ecosystem leverage: Dialogic, Godot Steering AI, Spine Godot, gdUnit4 integrate directly without interop glue.
- Simpler build chain (no .NET SDK for shell + bundled modes).
- Faster iteration cycle for a solo Steward.
- One language mental model across the shell layer.
- No `JsonSerializer` reflection AOT scar. No `__Internal` DllImport resolver. No chunked-encoding JSON POST scars. The specific v1 pains do not recur.

### Negative

- v1 C# muscle does not transfer directly; new fluency required.
- Gradual typing requires discipline (static type annotations on public API, by project convention above).
- Smaller third-party library ecosystem than NuGet; compensated by Hard Rule 19 and GDExtension for narrow native needs.
- Debugging tooling less sophisticated than Rider.

### Mitigations

- **gdUnit4** adopted as testing framework.
- **Required static type annotations** on all public API surfaces (above).
- **GDExtension** vendoring budget for load-bearing native needs (libsodium, performance hotspots). Specific decisions are per-feature in Stage 1+.
- **`docs/gdscript-style.md`** codifies conventions.

---

## What happens next

1. **Constitution Appendix B.A** moves from "Still open (highest priority)" to "Resolved" with a pointer to this ADR.
2. **Constitution Article 20 §20.1 Hard Rules 1–4** no longer need the "language-neutral pending ADR-005" qualifier — the GDScript idioms above are now the operative rules.
3. **Stage 1 kernel scaffolding opens** — the shell's first autoloads, `AgentClient` interface, `CanonCatalog`, `AuthSession`, `RngService`, and the first mode's skeleton.
4. **ADR-006 (AgentBridge response contract)** writes its idioms in GDScript (`Callable` token providers, signal-based stream events).
5. **ADR-007 (Mode declarative language spec)** can reference GDScript as the host for the declarative interpreter.
6. **ADR-011 (Trust protocol spec)** resolves the Godot-`Crypto`-vs-GDExtension-libsodium question for X25519 sealed boxes.

---

## Open questions carried forward (Stage 1+)

- **Cosmos-logos envelope sealing primitive.** Godot `Crypto` supports Ed25519 signing + AES-GCM but not X25519 `crypto_box_seal` natively. GDExtension libsodium is the likely answer; resolved in **ADR-011**, not here.
- **Signing for content signatures.** Godot's built-in `Crypto.sign` / `Crypto.verify` with Ed25519 is sufficient; no GDExtension needed.
- **GDExtension-C# fallback.** Leave the door open for GDExtension-hosted C# if a future narrow need emerges (e.g., a very specific NuGet-only crypto primitive). No scoping until a concrete case appears.

---

## References

### Internal

- **Constitution Article 2** — What Omens Is (OS framing).
- **Constitution Article 6** — The Shell Kernel.
- **Constitution Article 7 §7.8** — Mode code: bundled vs downloaded (Path C forever).
- **Constitution Article 7 §7.9** — Mode distribution (bundled / canonical downloadable / Guild-approved).
- **Constitution Article 20 §20.1** — Hard Rules 1–5, now resolved per this ADR.
- **Constitution Article 21 §21.2** — v1 integration libraries kept as reference only.
- **Constitution Appendix B.A** — this question, now resolved.
- **ADR-002** — Godot 4.6.2 as the launch engine (unchanged).

### Stage 0 R&D studies

- `docs/studies/the-mirror.md` — closest platform-platform precedent; entirely GDScript.
- `docs/studies/godot-multiplayer.md` — multiplayer from GDScript.
- `docs/studies/dialogic.md` — plugin + Resource-as-event pattern, GDScript-native.
- `docs/studies/ios-mode-loading-constraints.md` — iOS `.pck` is GDScript-only at runtime.
- `docs/studies/engine-as-os-precedents.md` — one-scripting-language precedent across Roblox (Luau), UEFN (Verse), Dreams (visual-only).

### External

- Godot 4 documentation: [GDScript basics](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html).
- Godot 4 documentation: [Exporting for the Web](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html).
- Godot 4 documentation: [Exporting packs, patches, and mods](https://docs.godotengine.org/en/stable/tutorials/export/exporting_pcks.html).
- [Dialogic 2](https://github.com/dialogic-godot/dialogic) — reference project.
- [The Mirror](https://github.com/mirror-engine/the-mirror) — reference project.
- [gdUnit4](https://github.com/MikeSchulze/gdUnit4) — testing framework.

### Pre-decision canvas

The full four-options comparison with both C# and GDScript branches of Hard Rules 1–5 is preserved in the git history at commit `25c9c1a`. Reviewers who want to see the rejected branches can `git show 25c9c1a -- docs/adr/ADR-005-shell-scripting-language.md`.

---

**End of ADR-005. Status: Accepted — GDScript. Stage 1 unblocked.**

*Γένοιτο.*
