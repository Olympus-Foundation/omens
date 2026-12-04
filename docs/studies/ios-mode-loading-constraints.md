# Study — iOS Mode-Loading Constraints

**Subject:** Apple App Store Review Guidelines applied to Omens's mode system (Constitution Article 7 §7.8, resolving Appendix B.5). Specifically: can user-authored modes exist on iOS? Under what conditions? What architectural postures does Apple require?
**Studied:** 2026-12-03
**Study author:** Claude (alchemisthomer agent), Stage 0 R&D
**Why we study it:** This is the constitutional go/no-go question for user-authored content on iOS. The Mirror sidestepped it by skipping iOS. Omens's iOS-first commitment requires us to answer it affirmatively or constrain the architecture accordingly.

---

## TL;DR — the four findings that resolve Appendix B.5

1. **User-authored interpreted scripts are allowed on iOS.** App Store Review Guideline 4.7 explicitly permits "HTML5 and JavaScript mini apps and mini games" and does not enumerate interpreted language exclusively; Lua on Roblox is the canonical living precedent, running since ~2013 and expanded to in-app creation on iPhone/iPad in July 2026.
2. **Godot 4 supports exactly the architecture Omens needs on iOS** — runtime loading of signed `.pck` files via `ProjectSettings.load_resource_pack()`, with GDScript (not C#) as the only runtime scripting language. AES-256-GCM encryption of GDScript in packs is supported. This is a load-bearing engine capability that validates Constitution Article 7 §7.8.
3. **Compliance with 4.7 and 1.3 is architectural, not optional.** Age-restriction mechanism, parental gate, content-safety filtering, reporting mechanism, no third-party analytics, no personally-identifiable data to third parties, universal links for all user-authored content, data-minimization, revocable consent, account deletion in-app — all must exist before user-authored modes land on iOS.
4. **The 7% tithe needs careful framing to avoid 3.2.2(iv).** Guideline 3.2.2(iv) prohibits "collecting funds within the app for charities and fundraisers" unless the developer is an approved nonprofit. Omens must architect the tithe as **the developer (Olympus-Foundation) donating a portion of its own revenue**, not as users donating in-app. Olympus-Foundation's 501(c)(3) status (to be verified) provides a safe harbor regardless.

---

## 1. The relevant guidelines

Four Apple App Store Review Guidelines (as of 2026-12-03) bear on Omens's architecture:

### 1.1 Guideline 4.7 — Mini apps, mini games, streaming games, chatbots, plug-ins, and game emulators

> "Apps may offer certain software that is not embedded in the binary, specifically: HTML5 and JavaScript mini apps and mini games; Streaming games; Chatbots; Plug-ins; Retro game console and PC emulator apps can offer to download games."

**Developer responsibility:**
> "You are responsible for all such software offered in your app, including ensuring that such software complies with these Guidelines and all applicable laws."

**4.7.1 — Software offered must:**
- Follow all privacy guidelines (Guideline 5.1).
- Include a method for filtering objectionable material.
- Include a mechanism to report content and timely responses to concerns.
- Include ability to block abusive users.
- Follow Guideline 3.1 for digital goods.

**4.7.2 — Platform API restrictions:**
> "Your app may not extend or expose native platform APIs or technologies to the software without prior permission from Apple."

**4.7.3 — Data/privacy permissions:**
> "Your app may not share data or privacy permissions to any individual software offered in your app without explicit user consent in each instance."

**4.7.4 — Index/discoverability:**
> "You must provide an index of software and metadata available in your app. It must include universal links that lead to all of the software offered in your app."

**4.7.5 — Age restrictions:**
> "Your app must provide a way for users to identify software that exceeds the app's age rating, and use an age restriction mechanism based on verified or declared age to limit access by underage users."

### 1.2 Guideline 1.3 — Kids Category

> "The Kids Category is a great way for people to easily find apps that are designed for children. [...] These apps must not include links out of the app, purchasing opportunities, or other distractions to kids unless reserved for a designated area behind a parental gate."

**Privacy restrictions for Kids Category:**
> "Kids Category apps may not send personally identifiable information or device information to third parties. Apps in the Kids Category should not include third-party analytics or third-party advertising."

Limited exceptions:
- Third-party analytics only if services do NOT collect/transmit IDFA or any identifiable info about children.
- Third-party contextual ads only if services have publicly documented practices for Kids Category apps that include human review of ad creatives for age appropriateness.

### 1.3 Guideline 3.2.2(iv) — Unacceptable business model concerns

> "Unless you are an approved nonprofit or otherwise permitted under Section 3.2.1(vi), collecting funds within the app for charities and fundraisers. Apps that seek to raise money for such causes must be free on the App Store and may only collect funds outside of the app, such as via Safari or SMS."

### 1.4 Guideline 5.1.1 — Data collection and storage

- Privacy policy required, listing all data collected, third-party sharing, retention policies.
- Users can revoke consent and request deletion.
- Data minimization — only data relevant to core functionality.
- Account deletion in-app required if account creation is offered.
- Non-direct data collection not permitted.

## 2. The Roblox precedent

Roblox has run user-authored Lua games on iOS since approximately 2013. It was the model for Apple's 4.7 guideline language — Apple created the "mini games" category partly to accommodate Roblox's shape.

**Roblox's architecture (public understanding):**
- User-authored games are Lua (actually Luau — Roblox's sandboxed Lua variant).
- Luau runs in a sandboxed VM with restricted API surface — no file I/O, no arbitrary network, no reflection, no native code loading.
- Content moderation at upload time (automated classifier + human review for flagged).
- Age-rating per experience; app-level age restriction enforced.
- Report / block mechanisms on every surface.
- Parental controls and screen-time integration.

In **July 2026**, Roblox expanded to allow game *creation* on iPhone and iPad, not just playing. This is Apple's most recent public tolerance of user-authored content creation on iOS. ([9to5Mac, 2026-07-16](https://9to5mac.com/2026/07/16/roblox-adding-game-creation-feature-to-iphone-and-ipad-app/))

**The caveat:** industry commentary (e.g., [blakeir.com](https://blakeir.com/why-is-roblox-allowed-on-the-app-store)) suggests Roblox benefits from a "special relationship" with Apple that smaller apps may not share. Omens cannot assume automatic approval.

**Historical rejections for similar patterns:**
- Facebook Gaming App (removed instant-play functionality under Apple pressure).
- Microsoft's xCloud (required individual game listings; shipped as web app instead).
- Epic Games (removed over payment disputes, not content model).

**Implication:** the guideline language permits the pattern; enforcement is case-by-case. Omens's posture should be: comply strictly with 4.7's explicit requirements, do more than the minimum, and target the Kids Category (which has stricter but clearer rules).

## 3. Godot 4's iOS capabilities

Godot 4 explicitly supports runtime pack loading on iOS:

```gdscript
# Load a .pck or .zip at runtime; assets + scripts become addressable as res://
ProjectSettings.load_resource_pack("user://downloaded/odyssey-mode-v2.pck")

# After loading, scenes and scripts inside the pack are loadable:
var mode_scene = load("res://modes/odyssey/scene.tscn")
```

**Critical constraint:** GDScript is the only scripting language supported in runtime-loaded packs on iOS. Compiled C# cannot be loaded at runtime — Apple's native-code policy blocks it. GDScript is bytecode interpreted by Godot's embedded VM, which is categorically "interpreted content" under 4.7.

**Encryption:** `GODOT_SCRIPT_ENCRYPTION_KEY` env var at export time encrypts GDScript with AES-256-GCM; same key embedded in the binary decrypts at load. This lets Omens:
- Sign packs with Steward / Guild / user Ed25519 keys.
- Encrypt pack contents to prevent trivial tampering and reverse-engineering.
- Verify signature chain before `load_resource_pack()`.

**Embedding Godot in iOS apps** is also now simpler (per [christianselig.com, 2025-05](https://christianselig.com/2025/05/godot-ios-interop/)), expanding the range of integration patterns available.

## 4. Omens's architectural posture

### 4.1 Mode tiers by authorship

Given the engine capabilities and Apple's rules, Omens adopts a **tiered mode-authoring architecture**:

| Tier | Author | Scripting | Distribution | Apple compliance |
|---|---|---|---|---|
| **Canonical** | Steward + maintainers | Full C# + GDScript | Bundled in .ipa | Trivially compliant — part of the app binary |
| **Guild-approved** | Approved Scribes / Artists | GDScript only, Steward-signed | Runtime .pck download | Clear 4.7 compliance; Guild review is the human moderation layer |
| **Community** | Verified Readers | Data-only OR sandboxed GDScript | Runtime .pck download, user-signed | 4.7 compliance; automated content safety + report/block mechanisms |
| **Kid-authored** | Under-13 Readers | Data + behavior trees only (no scripts) | Via OMENS Studio Web + parent co-sign | Strictest; declarative only; parental-gate everywhere |

**Default stance on iOS:** canonical + Guild-approved tiers ship first. Community and kid-authored tiers come post-v3.x when Apple-relationship trust is established.

### 4.2 Required capabilities for user-authored modes on iOS (4.7 compliance)

To ship any user-authored mode tier on iOS, Omens MUST have:

- **Age-restriction mechanism** — per-mode `age_minimum` filters discovery (Constitution Article 11 §11.4 already specifies this).
- **Content safety classifier** — on every submitted mode, automated scan + Guild review hold for flagged content (Constitution Article 17 §17.7).
- **Report / takedown mechanism** — accessible from every mode surface. <24h takedown response time.
- **Block user mechanism** — a Reader can block another Reader; blocked content and chat is filtered.
- **Universal links** — every mode has a universal link `omens://modes/<mode_id>` that resolves inside the app.
- **Mode index** — a browsable catalog of available modes with metadata (name, description, age rating, author, screenshots).
- **Steward-signing chain** — every loaded pack's signature is verified against the trust chain (Constitution Article 16).
- **Parental controls** — age-gating, purchase gating, content gating. Parental dashboard for under-13 Readers (Constitution Article 17 §17.3).

### 4.3 Sandbox posture for user scripts

For Community-tier modes that ship GDScript:

- Godot does NOT provide a built-in GDScript sandbox. This is a build-it-ourselves surface.
- Options for sandbox implementation:
  1. **Allowlisted API surface** — mode scripts can only call a whitelisted set of Omens-shell methods; direct Godot node access (`Node.get_node()`, `Node.get_tree()`, `ResourceLoader.load`, `OS.*`, `FileAccess.*`) is intercepted and blocked.
  2. **AST-walk pre-validation** — before loading a .pck, parse its GDScript, reject disallowed symbols.
  3. **Custom scripting language** — Omens invents a Lua-equivalent mini-language (opinionated, declarative-heavy). Highest effort; highest control.
- **For v2 shipping**: start with option 2 (AST-walk) + the whitelist in option 1 enforced at Guild review. Option 3 is deferred.

### 4.4 Kids Category considerations

If Omens targets the Kids Category (likely — our primary audience is children):

- **No third-party analytics.** Already in Constitution Article 1 §1.1.9. Compliant.
- **No third-party advertising.** Already in Constitution Article 1 §1.1.8. Compliant.
- **No IDFA transmission.** Omens doesn't use IDFA at all. Compliant.
- **No personally-identifiable info to third parties.** Already in Constitution Article 17 §17.2. Compliant.
- **Parental gate** for purchases, external links, cross-Reader features. Required on the sign-up/onboarding flow for under-13 Readers.
- **No distractions behind the parental gate**: shell surfaces for parental controls, settings, account management must be gated.

**Non-obvious consequences:**
- Shell UI must detect under-13 Readers and reduce feature surface by default.
- "Remember me" sign-ins, cross-device sync, chat with non-friended Readers, public Library visibility — all gated or disabled.
- The Steward's account cannot use third-party sign-on providers that fail the Kids Category privacy bar. SIWA (Sign in with Apple) is the safest; Google/Microsoft/GitHub require additional review.

**Trade-off:** marketing under the Kids Category is more restrictive (no promoted pricing, no "upgrade" prompts, no social features without parental consent) but opens the audience that Omens's manifesto actually targets. Steward call.

### 4.5 The 7% tithe and 3.2.2(iv)

Guideline 3.2.2(iv) is a landmine if the tithe is framed as "users donating to charity."

**Safe architecture (recommended):**

- The user pays Apple $N for a subscription.
- Apple takes its platform tax (15-30%).
- Olympus-Foundation (the developer) receives the remaining revenue.
- **Olympus-Foundation** routes 7% of that revenue to the Reader's chosen cause. This is Olympus-Foundation's own contribution; the user is not donating.
- UI framing: "**Olympus-Foundation's Giving** — 7% of our revenue routes to your chosen cause" (not: "your 7% donation to charity").

This is Epic Games's model with Fortnite's charity events — Epic donates company revenue; users pay normal prices.

**Alternative safe harbor:**

- **Olympus-Foundation is a registered 501(c)(3)** (name literally includes "Foundation"; status to be verified). If so, 3.2.2(iv)'s nonprofit exception applies directly: approved nonprofits are permitted to collect funds within the app for charities.

**Action items:**
- Verify Olympus-Foundation's tax-exempt status with the Steward.
- Regardless of status, re-frame all tithe-related UI to avoid "user donation" language.
- Review all receipts, onboarding copy, settings panels for compliance with 3.2.2(iv).

**NOT recommended:** architecting the tithe as "user chooses to donate 7%." Even if 501(c)(3) safe-harbor applies, the UI would read as "in-app donation collection," triggering review scrutiny. Keep it on the developer side.

### 4.6 The "developer provides index" requirement (4.7.4)

> "You must provide an index of software and metadata available in your app. It must include universal links that lead to all of the software offered in your app."

Omens's **Canon Catalog** (Constitution Article 11) is the natural home for this:
- Every mode in the catalog has a canonical URL: `https://omens.olympus-foundation.app/modes/<mode_id>`
- In-app surface: `omens://modes/<mode_id>` universal link that opens the mode.
- The catalog API (per whitepaper) serves the index; Apple can review the full set of available content.

This architecture is Apple-friendly. User-authored modes, once published to canonical (or community tier), appear in the catalog with the required metadata.

### 4.7 Parental dashboard architecture

For under-13 Readers, a parent-controlled dashboard must exist. Parent can:
- See every mode their child has played.
- See every chat / mentor transcript.
- See every purchase and tithe accrual.
- Set per-Reader content filters (age bracket, themes, author tiers).
- Approve or reject new-mode installations.
- Receive email digests of their child's activity.
- Report concerning content directly to Guild curation.

This surface is required by Apple's Kids Category rules and by COPPA (U.S.) / GDPR-K (EU).

**Implementation:** the dashboard is a parent-authenticated web app at `parents.omens.olympus-foundation.app`, not an iOS surface. iOS app shows only the under-13-filtered experience. Parent signs in via separate credentials.

## 5. Decision matrix — what ships on iOS when

| Feature | v2 ship (minimum) | Rationale |
|---|---|---|
| Canonical modes (C# + GDScript) | ✅ Yes | Compiled in .ipa; no Apple concern |
| Guild-approved modes (GDScript, Steward-signed) | ⚠️ Yes with curation | 4.7 compliance achievable; Guild review is the moderation layer |
| Community modes (user-signed) | ❌ No | Deferred to post-v3.x; needs moderation scale-up + Apple-trust buildup |
| Kid-authored modes | ❌ No | Deferred further; needs OMENS Studio + parental flow + strict sandbox |
| Mentor AI (Olympus-Grid-routed) | ✅ Yes | AI chatbot allowed under 4.7 for mini-game context |
| Mentor AI (BYOK direct) | ✅ Yes | Reader's own key; Reader paid provider; Omens is passthrough |
| Multiplayer (canonical modes) | ✅ Yes | Within app functionality |
| Multiplayer (user modes) | ⏳ With modes | Depends on mode tier shipping |
| Parental dashboard | ✅ Required | Kids Category / COPPA mandatory |
| Age-gating | ✅ Required | 4.7.5 mandatory |
| Report / block mechanism | ✅ Required | 4.7.1 mandatory |
| Third-party analytics | ❌ Never | Constitution immutable + Kids Category prohibits |
| Third-party ads | ❌ Never | Constitution immutable + Kids Category prohibits |

## 6. Open questions

1. **Olympus-Foundation's tax-exempt status.** Verify 501(c)(3) registration. If registered, 3.2.2(iv) safe harbor applies directly.
2. **Apple's acceptance of Omens's specific user-mode architecture.** No way to know without submitting. Strategy: ship canonical-only v2 first; land on the App Store; establish trust; then propose Guild-approved tier via App Review Board inquiry.
3. **Content safety classifier choice.** Anthropic's moderation endpoint, Perspective API, custom? Constitution Open Question B.10. Resolve for Guild-approved tier.
4. **GDScript sandbox implementation path.** AST-walk + API allowlist is the recommended v2 approach. Needs engineering sizing.
5. **Parental dashboard — platform.** Web app is proposed; alternatives are a separate "Omens Parent" iOS app (unlikely; adds overhead). Lock the decision.
6. **Universal link scheme.** `omens://` vs `https://` universal-link bridging. Apple prefers HTTPS-based universal links for compatibility. Resolve the URL shape before first ship.
7. **Kids Category vs 12+ rating.** Memory `project_audience_floor_13plus.md` notes the current stance is 12+ rating, NOT Kids Category registration. This study suggests Kids Category is architecturally justifiable and matches the manifesto. Steward call on positioning.
8. **In-app purchases and Apple's 30% tax.** How does Omens handle the Apple tax vs tithe interaction? Does the 7% route from pre-tax or post-tax revenue? Constitutional Article 12 §12.7 implies post-tax; the receipt example confirms. Verify.

## 7. Recommendations

1. **Verify Olympus-Foundation 501(c)(3) status immediately.** This is a 30-minute piece of homework with large downstream implications.
2. **Lock tithe UI language to "Olympus-Foundation's Giving"** or similar developer-first framing. No "your donation" / "charitable contribution" copy in user-facing surfaces.
3. **Target Kids Category** at launch unless the Steward has strong reasons otherwise. The manifesto says children; the category serves them; the architecture already complies.
4. **Scope user-authored modes to Guild-approved tier only at v2 launch.** Defer Community and Kid-authored tiers to post-v3.x. Reduces moderation load; simplifies App Review; preserves the kids-first promise.
5. **Build the parental dashboard early.** It's a cross-cutting dependency for Kids Category launch. Should land in v2, not as a v3 add-on.
6. **Plan for Apple review submission early.** Even without a ship date, preliminary App Review consultations can be requested; Apple will review architecture before code submission under Enterprise programs or for high-profile apps.

## 8. References

- [Apple App Store Review Guidelines](https://developer.apple.com/app-store/review/guidelines/) — primary source
- [Godot 4 Exporting PCKs documentation](https://docs.godotengine.org/en/stable/tutorials/export/exporting_pcks.html) — PCK runtime loading
- [Godot 4 iOS Interop (Christian Selig, 2025)](https://christianselig.com/2025/05/godot-ios-interop/) — embedding Godot in iOS
- [Roblox Build creation on iPhone/iPad (9to5Mac, 2026-07-16)](https://9to5mac.com/2026/07/16/roblox-adding-game-creation-feature-to-iphone-and-ipad-app/)
- [AI-Generated Roblox Games (AppleInsider, 2026-07-16)](https://appleinsider.com/articles/26/07/16/ai-generated-roblox-games-are-about-to-get-much-easier-to-make-on-iphone)
- [Why is Roblox allowed on the App Store? (blakeir.com)](https://blakeir.com/why-is-roblox-allowed-on-the-app-store) — industry speculation on Apple's special relationship
- [HN discussion — Roblox App Store compliance](https://news.ycombinator.com/item?id=41287755)

---

## Appendix — compliance checklist for user-authored modes on iOS

Before any user-authored mode tier ships on iOS, verify:

- [ ] GDScript (not C#) is the only scripting language in user-authored packs.
- [ ] Packs are signed with the appropriate trust-chain key (Steward / Guild / user).
- [ ] Pack signature is verified before `load_resource_pack()`.
- [ ] GDScript sandbox (AST-walk + allowlist) rejects disallowed symbols.
- [ ] Every mode has an `age_minimum` field; shell filters discovery.
- [ ] Automated content safety scan runs on every submission.
- [ ] Guild review gate for Guild-approved tier.
- [ ] Report mechanism accessible from every mode surface.
- [ ] Block user mechanism works end-to-end.
- [ ] Universal link resolves to correct mode.
- [ ] Mode index API returns all available modes with metadata.
- [ ] Parental dashboard surfaces per-child mode history + controls.
- [ ] Under-13 Readers get reduced feature surface by default.
- [ ] No third-party analytics anywhere in the shell or in modes.
- [ ] No third-party advertising anywhere.
- [ ] No IDFA collection anywhere.
- [ ] Tithe UI framed as "Olympus-Foundation's Giving," not user donation.
- [ ] Privacy policy published and linked from app + App Store Connect.
- [ ] Account deletion works in-app.
- [ ] Data export works in-app.

---

**Status:** Resolves Constitution Appendix B.5 with a clear decision tree. Recommends a tiered mode-authoring architecture, canonical-first v2 launch, Kids Category positioning, and immediate verification of Olympus-Foundation's 501(c)(3) status.
