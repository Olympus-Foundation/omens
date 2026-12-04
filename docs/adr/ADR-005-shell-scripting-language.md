# ADR-005 — Shell Scripting Language

- **Status:** **Undecided — Steward deliberation pending. Blocks Stage 1.**
- **Date opened:** 2026-12-03
- **Author:** Claude (alchemisthomer agent)
- **Deciders:** Steward (G. W. Homer / @alchemisthomer). This ADR is a **decision canvas**, not a decision.
- **Supersedes:** Nothing. v1 Omens was built in C# via Godot Mono; Article 21 §21.2 holds the v1 integration libraries as "reference only" and §21.3 throws the v1 scenes. This ADR makes the forward choice, not a supersession.

---

## Why this ADR exists

Constitution **Appendix B.A** names this question. Constitution **Article 20 Hard Rules 1–5** were deliberately written language-neutral in v0.3.2 pending this ADR. **Stage 1 does not begin** until this is decided.

The decision is: **what language does the Omens shell (and the modes bundled in the .ipa) use?**

What this ADR does **not** decide:
- Engine choice — settled by **ADR-002** (Godot 4.6.2).
- Language of **user-authored** modes — settled by Constitution **§7.8** (data-only forever, no scripts, regardless of signer).
- Whether there's an engine at all — settled by the Manifesto and the Constitution.

What hangs on this decision:
- The idioms of Hard Rules 1–5 (currently language-neutral).
- The v1 code we re-use vs re-build from scratch.
- The iOS / web export surface area.
- The ecosystem (plugins, testing, hiring) the shell lives inside.

---

## Context

### Constraints binding the decision

1. **Engine is Godot 4.6.2** (ADR-002). No forking (Hard Rule 18).
2. **iOS is the launch platform.** Apple's App Store Review Guideline 4.7 permits interpreted content inside a shell app. See `docs/studies/ios-mode-loading-constraints.md`.
3. **iOS runtime pack loading supports GDScript only.** Compiled C# cannot be loaded from a downloaded `.pck` on iOS (Godot docs; Stage 0 Apple-constraint study). This affects *future* downloaded content, not the bundled shell — but it means a C# shell and GDScript downloaded content could never share a runtime path.
4. **Web export is a stated Omens surface** (Constitution §2.1, README architecture diagram). Godot 4 web export is first-class for GDScript; experimental for C#.
5. **Build nothing the ecosystem gives** (Hard Rule 19). Default to Godot's own tooling and the Godot plugin ecosystem; vendor only what is load-bearing.
6. **Solo Steward.** Cognitive overhead and build-chain complexity are real costs. Steward has existing fluency in C# from v1.
7. **Reflection-based serialization is forbidden** on the network and persistence hot path (Hard Rule 1). The *reason* for that rule came from a v1 C# scar; the rule applies regardless of language choice.

### Evidence base — Stage 0 studies

- **`docs/studies/the-mirror.md`** — the only shipped, open-sourced Roblox-alternative-in-Godot. Entirely GDScript. 17 autoloads, substantial networking layer, in-world editor — all GDScript. The Mirror never used Godot C#.
- **`docs/studies/dialogic.md`** — 6,204 stars, mature plugin, GDScript-only. Its plugin + 28-module + Resource-as-event + Subsystem-base pattern (which Constitution Article 6 explicitly lifts for the shell kernel) is GDScript-native.
- **`docs/studies/godot-multiplayer.md`** — the multiplayer stack is documented and usable from both GDScript and C#; the GDScript examples are first-class, C# bindings are secondary.
- **`docs/studies/ios-mode-loading-constraints.md`** — iOS `.pck` is GDScript-only at runtime. Settled by Apple + Godot together; not negotiable.
- **`docs/studies/engine-as-os-precedents.md`** — Roblox ships a bespoke sandboxed Lua (Luau); UEFN ships Verse; Dreams is visual-only. None of them ship two scripting languages inside one engine. Hybrid is rare and expensive, industry-wide.

### v1 context — what's thrown and what's kept

Omens v1 was built in C# on Godot Mono. Article 21 settles what survives:

- **Kept (§21.1):** content JSON, source-text rules, approved translations, intro storyboard, character assets, cosmos-logos protocol knowledge, Plutus contract knowledge, canon-engine whitepaper. **None of these are C# code.**
- **Reference only (§21.2):** the v1 integration libraries (`integration/csharp/Omens.Integration.*`), Foundation v1 spec + deltas, combat system spec, revenue deltas doc, EOS-5.4 brief. **Specs and reference code, not live dependencies.**
- **Thrown (§21.3):** all v1 scene implementations, Party/Companion system, combat autoloads, HUD, SovereignAI v1, ReaderInventory autoload, GlobalSettingsModal. **The main consumers of the C# integration libraries.**

In practice: whichever language v2 uses, it will re-implement the cosmos-logos envelope, the Plutus API client, and the Olympus-Grid REST surface from the *contracts* (which are language-neutral), not from the v1 *code* (which was already demoted to reference). The language choice therefore determines engineering style going forward — not what code survives.

---

## Options evaluated

Four options, each with pros and cons stated plainly. No verdict sentences; the Steward decides.

### Option A — C# (.NET 8 via Godot Mono) for shell and bundled modes

**Pros:**
- Strong static typing; refactors are compiler-checked.
- `async`/`await` with mature type system; `CancellationToken` plumbing is first-class.
- Rider / Visual Studio / VS Code tooling is excellent for C# — debugger, refactoring, IntelliSense, test discovery.
- NuGet ecosystem is vast (xUnit, NUnit, Serilog, System.Text.Json source generators, Bogus, FluentAssertions, etc.).
- Steward has v1 experience in this environment; existing muscle.
- v1 integration libraries exist as reference (though demoted to reference-only per §21.2).
- Enterprise familiarity — easier handoff to contractors or future hires with industry C# backgrounds.
- `[JsonSourceGenerator]` + `Utf8JsonWriter` + `JsonDocument` gives a reflection-free serialization path that satisfies Hard Rule 1 natively.

**Cons:**
- **iOS .NET 8 AOT disables reflection-based JSON serialization at runtime.** v1 hit this painfully; v1 required rewriting every hot-path serializer. The *rule* (Hard Rule 1) now blocks the regression, but the discipline cost is real and permanent.
- **Godot 4.6 web export does not ship C#.** The web target in Constitution §2.1 and the README architecture diagram is foreclosed with C#.
- **Downloaded modes can't be C# on iOS regardless.** If downloaded content ever ships with scripts (which per §7.8 it won't — modes are data-only), the only runtime available would be GDScript. A C# shell talking to GDScript-only downloaded content has a permanent language seam at the kernel boundary.
- **Smaller Godot-C# community.** The Godot community overall is large; within Godot, the C# segment is a minority. Tutorials, plugins, asset-store resources default to GDScript. Dialogic, Godot Steering AI, Spine Godot — all GDScript-native.
- **Build chain overhead.** .NET SDK dependency; `omens.csproj` + `omens.sln`; NuGet; tooling for CI builds on headless Linux Godot. Non-trivial for a solo Steward.
- **The Mirror precedent.** The closest shipped platform-platform in Godot was 100% GDScript. There is no C#-shaped equivalent at this scale.
- **The `[DllImport("__Internal")]` fragility.** Godot Mono .NET 8 doesn't special-case `__Internal` the way legacy Mono did; v1 required a `[ModuleInitializer]` resolver. Any future native bridge (StoreKit, SIWA, libsodium) inherits this pattern.

### Option B — GDScript for shell and bundled modes

**Pros:**
- **iOS compatibility across the stack.** The shell runs under the same runtime that would load any future downloaded content. No language seam at the mode interface.
- **Web export works.** Godot 4 web export is first-class with GDScript.
- **Godot-native.** Every Godot 4 doc, tutorial, Udemy course, plugin, and asset-store resource defaults to GDScript. The ecosystem Hard Rule 19 tells us to lean on is here.
- **Precedent.** The Mirror. Dialogic. Godot Steering AI. The v1 Omens *scenes* that are being thrown were scenes regardless of script language; replacing them is a rewrite either way.
- **Simpler build chain.** No .NET SDK. No csproj. Godot-only toolchain. Headless Linux CI is a `godot --headless` command.
- **Faster iteration.** Hot-reload on many classes of edit. Editor re-import is fast. No compile-link step for script changes.
- **One language mental model.** Shell, bundled modes, and the GDScript portions of any future ecosystem plugin are all the same language.
- **gdUnit4 for testing** — mature, Godot-native, already the Dialogic standard.
- **No iOS AOT reflection scar.** GDScript's `JSON.stringify` / `JSON.parse_string` have no AOT problem because GDScript's runtime doesn't use .NET reflection at all.

**Cons:**
- **Gradual typing.** GDScript supports static type hints (`var x: int = 0`) but doesn't enforce them with a full compiler. Discipline substitutes for compiler enforcement.
- **Smaller third-party library ecosystem than NuGet.** Addressed by Hard Rule 19 + willingness to vendor via GDExtension when load-bearing.
- **v1 C# integration libraries not migrated as code.** They were already demoted to reference-only by Article 21 §21.2, so this is more a confirmation than a loss — but the Steward's v1 C# muscle doesn't transfer directly.
- **Hiring-pool consideration.** Enterprise developers know less GDScript than C#. For a solo-Steward project, this isn't a current constraint; for post-ratification Guild expansion, it is a consideration — though GDScript is also increasingly common in the indie-game space.
- **Debugging tooling** is less sophisticated than Rider for C#. Godot's built-in editor debugger has improved substantially in 4.x, but it's not peer with Rider.
- **No `async`/`await` with the same type-system discipline.** GDScript has `await`, but without the full `Task<T>` + `CancellationToken` typing. The cancellation discipline (Hard Rule 3 pattern) has to be hand-rolled with Callable + timer idioms.
- **Steward relinquishes v1 fluency.** Real cost — not a code cost but a cognitive one.

### Option C — Hybrid: shell in C#, bundled modes in GDScript

**Pros:**
- Could preserve some v1 C# muscle in the shell layer.
- Could use C#'s stronger typing where it matters most (identity, wallet, provenance).

**Cons:**
- **Two language mental models** for a solo Steward. Permanent cognitive overhead.
- **Language boundary at every mode-shell call.** `ModeContext` would be an interop surface — one more thing to debug when things go wrong.
- **C# iOS AOT fragility still applies** to the shell portions.
- **Still no web export** for the C# shell portion.
- **Build chain is union of both** — .NET SDK + GDScript toolchain. Worst of both.
- **No precedent at scale.** No shipping Godot project of comparable shape uses this hybrid.

### Option D — GDScript primary + GDExtension (C++/Rust) for narrow native supplements

Not an alternative to A or B — a *supplement* to B.

**When it earns its weight:**
- Cosmos-logos envelope sealing (libsodium bindings), if Godot's built-in `Crypto` class is insufficient for X25519 sealed-box.
- Any future performance-critical path identified during Stage 1+ (physics customization, large-scene streaming).

**When it doesn't:**
- Anything the GDScript shell can handle at a frame-rate budget — which, for UI + event routing + network calls, is nearly everything.

---

## The decision surface — what flips with the choice

| Concern | If **C#** wins | If **GDScript** wins |
|---|---|---|
| Hard Rule 1 idiom (no reflection-based serialization) | `Utf8JsonWriter` / `JsonDocument` / `[JsonSourceGenerator]`; `System.Text.Json` with `TypeInfoResolver` configured | Explicit `JSON.stringify(dict)` / `JSON.parse_string(text)`; forbid `inst_to_dict` / `str_to_var` |
| Hard Rule 2 idiom (explicit Content-Length) | `StringContent` with explicit `Content-Type` + charset; never `JsonContent.Create()` default | `HTTPRequest.request(url, headers, METHOD_POST, body)` with UTF-8 `PackedByteArray` body + explicit `Content-Length` |
| Hard Rule 3 idiom (no cached JWTs) | Pass `Func<CancellationToken, Task<string?>>`; call at request time | Pass `Callable` (bound to `AuthSession.ensure_fresh_access_token`); call at request time |
| Hard Rule 4 idiom (no direct RNG) | All RNG through `RngService.Stream("name")`; forbid `new Random()` / `Random.Shared` | All RNG through `RngService.stream("name")`; forbid `randi()` / `randf()` / `RandomNumberGenerator.new()` outside `scripts/rng/` |
| iOS build pipeline | Godot export → `fix-ios-export.py` patcher (Swift bridge, entitlements, deployment target) → Xcode → devicectl. `__Internal` DllImport resolver load-bearing. | Godot export → Xcode → devicectl. Simpler; no C# marshalling layer. |
| Web export | **Blocked** on Godot 4.6. | Available. |
| Testing framework | xUnit or NUnit under `dotnet test` | gdUnit4 under `godot --headless` runner |
| v1 integration-lib reuse | Available as reference; close transliteration possible | Available as reference; concepts carry, code does not |
| Build chain | .NET SDK + Godot toolchain | Godot toolchain only |
| Native bridges (SIWA, StoreKit, libsodium) | C# P/Invoke via `[DllImport("__Internal")]` + resolver; Swift bridge compiled into Xcode project | GDExtension built per-platform; or Godot's built-in `Crypto` / `OS` surfaces where sufficient |
| Downloaded-mode runtime (future) | Would be a different language (GDScript) → permanent seam at the kernel boundary | Same language as shell → no seam |
| Steward's existing fluency | Transfers | Does not transfer; new fluency required |

---

## Hard Rules 1–5 — bifurcated resolution pending the decision

Constitution Article 20 §20.1 Rules 1–5 are language-neutral pending this ADR. Each flavor below is complete; only one takes effect, driven by the decision above.

### If C# wins

**Rule 1 (consolidated with former Rule 5) — No reflection-based serialization**

- **Forbidden:** `JsonSerializer.Serialize<T>(obj)` and `JsonSerializer.Deserialize<T>(json)` without an explicitly configured `TypeInfoResolver`. `JsonNode.ToJsonString()` is forbidden on the hot path (it routes through reflection on some .NET 8 shipped versions).
- **Required:** `Utf8JsonWriter` for writes; `JsonDocument` for reads. `System.Text.Json` with `[JsonSourceGenerator]` and explicit `JsonSerializerContext` is permitted.
- **CI check:** grep for `JsonSerializer.Serialize` / `JsonSerializer.Deserialize` without a `TypeInfoResolver` argument; non-test occurrences fail the build.

**Rule 2 — Network request bodies use explicit Content-Length**

- **Forbidden:** `JsonContent.Create(obj)` on outbound requests (defaults to `Transfer-Encoding: chunked`).
- **Required:** `new StringContent(json, Encoding.UTF8, "application/json")` (forces Content-Length).

**Rule 3 — No cached JWTs at construction**

- **Forbidden:** passing a JWT `string` into a client constructor.
- **Required:** pass `Func<CancellationToken, Task<string?>>` token provider; invoke per request.

**Rule 4 — No direct `Random` outside `RngService`**

- **Forbidden:** `new Random()`, `Random.Shared.Next()`, `RandomNumberGenerator.GetInt32()` outside `scripts/rng/`.
- **Required:** `RngService.Stream("name").Next()`.

**Rule 5 — Retired (merged into Rule 1 per v0.3.2 collapse).**

### If GDScript wins

**Rule 1 (consolidated with former Rule 5) — No reflection-based serialization**

- **Forbidden:** `inst_to_dict()`, `str_to_var()`, and any dynamic property-walking for persistence or on the network hot path.
- **Required:** `JSON.stringify(dict)` for writes; `JSON.parse_string(text)` for reads. Each `dict` is assembled explicitly in code, not walked by reflection.
- **CI check:** grep for `inst_to_dict` / `str_to_var` in `addons/omens/**/*.gd`; non-test occurrences fail the build.

**Rule 2 — Network request bodies use explicit Content-Length**

- **Required:** `HTTPRequest.request(url, headers, HTTPClient.METHOD_POST, body)` with `body` as a UTF-8 `PackedByteArray`. Headers must include explicit `Content-Type: application/json; charset=utf-8` and `Content-Length: <bytes>`. No chunked encoding.

**Rule 3 — No cached JWTs at construction**

- **Forbidden:** passing a JWT string into a client constructor.
- **Required:** pass a `Callable` returning a fresh access token when invoked:
  ```gdscript
  var client := AgentClient.new(
      Callable(AuthSession, "ensure_fresh_access_token")
  )
  ```

**Rule 4 — No direct `randi()` / `randf()` outside `RngService`**

- **Forbidden:** `randi()`, `randf()`, `randf_range()`, `RandomNumberGenerator.new()` outside `scripts/rng/`.
- **Required:** `RngService.stream("name").randi()`.

**Rule 5 — Retired (merged into Rule 1 per v0.3.2 collapse).**

---

## Consequences — split by branch

### If **C#** is chosen

**Positive:**
- Steward's v1 muscle transfers directly.
- Compiler-checked refactoring on the shell.
- `async`/`await` discipline with full type system.
- NuGet library leverage.

**Negative:**
- Web export foreclosed until Godot ships C# web export (not on the 4.6 roadmap as of this ADR).
- iOS AOT discipline required forever (reflection-free serialization, `__Internal` resolver maintained).
- Permanent language seam at the kernel boundary if downloadable modes ever carry scripts (they won't per §7.8, but the seam exists at the loader interface regardless).
- Smaller Godot-C# ecosystem; many useful Godot plugins are GDScript-first and require interop glue.

**Mitigations:**
- `[JsonSourceGenerator]` + `JsonSerializerContext` make reflection-free JSON ergonomic.
- `fix-ios-export.py` from v1 can be lifted directly and maintained.
- `__Internal` resolver is a one-time piece of infrastructure, not a per-feature cost.

### If **GDScript** is chosen

**Positive:**
- iOS compatibility across the stack; one runtime path.
- Web export unblocked.
- Ecosystem alignment: Dialogic, Godot Steering AI, Spine Godot, gdUnit4 integrate directly.
- Simpler build chain (no .NET SDK for shell + bundled modes).
- Faster iteration for a solo Steward.
- One language mental model throughout the shell layer.

**Negative:**
- v1 C# muscle does not transfer directly; new fluency required.
- Gradual typing requires discipline (static type annotations on public API).
- Smaller third-party library ecosystem than NuGet; compensated by Hard Rule 19 and GDExtension for narrow native needs.
- Debugging tooling less sophisticated than Rider.

**Mitigations:**
- Adopt gdUnit4 as the testing framework (Dialogic precedent).
- Require static type annotations on all public API surfaces (`func load_mode(mode_id: String, context: ModeContext) -> void:`); private helpers may infer.
- Vendor libsodium / crypto via GDExtension when load-bearing.
- Codify conventions in `docs/gdscript-style.md` (naming, autoloads, signal naming, Rules 1–4 specifics).

### If **Hybrid (Option C)** is chosen

**Negative (dominant):** inherits the cons of both; no clear mitigation path for a solo Steward. Documented for completeness; not recommended as a serious contender.

---

## Open questions (resolved during Stage 1 once the decision lands)

- **Cosmos-logos envelope sealing primitive.** Godot 4's built-in `Crypto` class supports Ed25519 signing and AES-GCM but does not natively support `crypto_box_seal` (NaCl sealed box, X25519-based). Either language path likely needs GDExtension libsodium for this surface. Resolve at Stage 1 Transport spike.
- **Signing for content signatures.** Godot's built-in `Crypto.sign` / `Crypto.verify` with Ed25519 is sufficient; no GDExtension needed.
- **Testing framework final choice** (GDScript branch): gdUnit4 vs GUT — lean gdUnit4 per Dialogic precedent.
- **C#-interop fallback** (GDScript branch): leave the door open for GDExtension-C# if a future need arises, but no scoping work until a specific case appears.
- **v1 C#-integration-lib close-transliteration budget** (C# branch): how much of v1's `integration/csharp/` is lifted verbatim vs rewritten? Not part of this ADR; part of Stage 1 scaffolding.

---

## How to close this ADR

The Steward adds one line to the **Status** field at the top:

```
Status: Accepted — GDScript. Decided <date>.
```

or

```
Status: Accepted — C#. Decided <date>.
```

or

```
Status: Accepted — Hybrid. Decided <date>.
```

Then:
1. Delete the losing branch's Hard-Rules sub-section (keep only the winning language's rules).
2. Delete the losing branch's Consequences sub-section.
3. Replace the "decision surface" table with a short "What was decided" paragraph.
4. Move Open-questions items specific to the losing branch to Appendix B.A closure.
5. Open Stage 1 kernel scaffolding against the decision.

The ADR is a living document only until the decision lands. After closure, it is historical.

---

## References

### Internal

- **Constitution Article 2** — What Omens Is (OS framing).
- **Constitution Article 6** — The Shell Kernel.
- **Constitution Article 7 §7.8** — Mode code: bundled vs downloaded (Path C forever).
- **Constitution Article 7 §7.9** — Mode distribution (bundled / canonical downloadable / Guild-approved).
- **Constitution Article 20 §20.1** — Hard Rules 1–5, language-neutral pending this ADR.
- **Constitution Article 21 §21.2** — v1 integration libraries kept as reference only.
- **Constitution Appendix B.A** — this question.
- **ADR-002** — Godot 4.6.2 as the launch engine.

### Stage 0 R&D studies

- `docs/studies/the-mirror.md` — closest architectural precedent; entirely GDScript.
- `docs/studies/godot-multiplayer.md` — multiplayer from GDScript (C# bindings available, secondary).
- `docs/studies/dialogic.md` — plugin + Resource-as-event pattern, GDScript-native.
- `docs/studies/ios-mode-loading-constraints.md` — iOS `.pck` is GDScript-only at runtime.
- `docs/studies/engine-as-os-precedents.md` — one-scripting-language precedent (Luau for Roblox, Verse for UEFN, visual-only for Dreams).

### External

- Godot 4 documentation: [GDScript basics](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html).
- Godot 4 documentation: [C# basics](https://docs.godotengine.org/en/stable/tutorials/scripting/c_sharp/c_sharp_basics.html).
- Godot 4 documentation: [Exporting for the Web](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html) — notes on C# web-export limitations.
- Godot 4 documentation: [Exporting packs, patches, and mods](https://docs.godotengine.org/en/stable/tutorials/export/exporting_pcks.html) — runtime `.pck` loading with GDScript.
- [Dialogic 2](https://github.com/dialogic-godot/dialogic) — reference project for the plugin pattern.
- [The Mirror (Mirror Classic)](https://github.com/mirror-engine/the-mirror) — reference project for the platform-platform pattern in GDScript.
- [gdUnit4](https://github.com/MikeSchulze/gdUnit4) — proposed testing framework for the GDScript branch.

---

## Appendix — v1 C# scars (factual history; informs but does not decide)

These are specific, documented pain points from v1 Omens, preserved here as historical context. They argue against the *C# path within Godot*, not against Godot itself. ADR-002 (Godot as launch engine) is unchanged either way.

1. **Reflection-based JSON on iOS .NET 8 AOT.** `JsonSerializer.Serialize<T>(...)` and `JsonSerializer.Deserialize<T>(...)` throw at runtime on iOS with "Reflection-based serialization has been disabled." v1 required rewriting every hot-path serializer to `Utf8JsonWriter` (write) and `JsonDocument` (read). The equivalent GDScript surface (`JSON.stringify` / `JSON.parse_string`) has no AOT-reflection problem.

2. **`[DllImport("__Internal")]` resolver.** Godot's Mono .NET 8 doesn't special-case `__Internal` the way legacy Mono did. v1 required a `[ModuleInitializer]` resolver mapping `__Internal` to `NativeLibrary.GetMainProgramHandle()` for Swift interop (SIWA, StoreKit). GDScript does not need this; GDExtension handles native interop through a different, Godot-managed mechanism.

3. **`JsonContent.Create()` and chunked encoding.** v1 `HttpClient.PostAsync` with `JsonContent.Create()` defaulted to `Transfer-Encoding: chunked`, which Ares's Express body parser rejected through ngrok with a cryptic `SyntaxError`. v1 required `StringContent` with explicit charset to force `Content-Length`. GDScript's `HTTPRequest` uses explicit `PackedByteArray` bodies and does not chunked-encode.

4. **iOS export pbxproj regeneration.** Godot's iOS export regenerates `omens.xcodeproj/project.pbxproj` and `omens.entitlements` from scratch on every export. v1 required `scripts/fix-ios-export.py` to re-apply Swift bridge additions, framework links, entitlements, and deployment-target bumps idempotently after each export. This is an iOS-specific pain regardless of language; GDScript does not eliminate it, but GDScript doesn't add Mono-runtime linking adjustments on top of it.

5. **C# iOS deployment target.** v1 required `IPHONEOS_DEPLOYMENT_TARGET` 14.0 → 15.0 for StoreKit 2. GDScript iOS export has fewer deployment-target constraints driven by language choice.

6. **Startup cost on device.** .NET AOT + Mono runtime on iOS adds measurable startup latency compared to GDScript-only Godot. Not launch-blocking, but a real cost at every cold start.

None of these scars argue against Godot itself; they argue for the GDScript path within Godot over the C# path within Godot. They are real, and they are not hypothetical — every one of them was debugged in v1. They are also not the only consideration; C# brings compensating benefits that the body of this ADR weighs.

---

**End of ADR-005. Status remains undecided until the Steward signs the Decision line above.**

*Γένοιτο.*
