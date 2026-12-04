# Study — Engine-as-OS Precedents

**Subject:** Roblox, Unreal Editor for Fortnite (UEFN) + Verse, and Dreams (Media Molecule / Sony) — the three serious attempts at the "engine is the platform" architecture that Omens is adopting.
**Studied:** 2026-12-03
**Study author:** Claude (alchemisthomer agent), Stage 0 R&D
**Why we study them:** Constitution Article 2 claims Omens is an operating system, not a game. That claim is architectural; three companies have shipped at scale on the same claim. Their choices — scripting language, sandboxing model, authoring tier, content moderation, revenue split, platform targeting — are the body of evidence Omens should learn from before building.

---

## TL;DR — findings that shape Omens's platform posture

1. **Every serious engine-as-OS ships a sandboxed scripting language designed for user-authored content.** Roblox has Luau (sandboxed Lua). UEFN has Verse (custom functional language, sandboxed). Dreams never exposed a scripting language — users compose visually through "logic gadgets." Omens cannot use raw GDScript for user-authored modes; it must either (a) adopt a sandboxed subset or (b) restrict user-authored content to data-only.
2. **Visual / no-code authoring is the default tier, scripting is the expert tier.** Roblox Studio supports both block-based (for kids, Roblox Build) and Luau (for coders). UEFN supports Verse with a Blueprint-like fallback (though Epic deprioritized Blueprints). Dreams is visual-only. Omens's tier structure (kid → scribe → community → canonical) is consistent with this: visual for the lower tiers, scripting for the upper.
3. **Live-edit sessions are a competitive advantage.** UEFN's live-edit (test in Fortnite while editing in UEFN) is a magical experience that makes the tool distinctive. The Mirror had the same pattern (networked editor + game-at-the-same-time). Omens should support live-edit as a first-class feature of OMENS Studio, not an afterthought.
4. **Age-gating, parental controls, and content moderation are platform responsibilities.** Every one of these platforms carries the regulatory load at the platform level, not the mode level. Omens's Constitution Article 17 already commits to this; this study validates it as industry-standard.
5. **Discoverability is a first-class product surface.** Roblox's home page, UEFN's Discover tab, Dreams's "Dreamsurfing" feed — all of these drive what players actually play. Algorithmic ranking, curated spotlights, follows, and friends-are-playing recommendations are each a separate feature; the platform must ship all of them. Constitution Article 11 (Canon) + Article 12 (Economy) + Article 13 (Kleos) touch this surface but do not fully specify it. Deferred to a future Article or a follow-up spec.

---

## 1. Roblox (the most relevant precedent)

### 1.1 Shape

- Founded 2006; launched 2007.
- 85+ million daily active users (2025).
- Platform: iOS, Android, Windows, macOS, Xbox, Meta Quest, PlayStation.
- Primary engine: custom C++ (Roblox's own), **not** Unreal, Unity, or Godot.
- Primary scripting language: **Luau** (Roblox's sandboxed Lua 5.1 variant).
- Authoring tool: **Roblox Studio** (free desktop app; new 2026: Roblox Build on iPad/iPhone).
- Revenue model: Robux (in-platform currency); creators earn via DevEx (Developer Exchange, $0.0035/Robux as of 2024, with threshold).

### 1.2 Luau — the scripting model to copy

Luau is the single most load-bearing piece of Roblox's architecture for Omens's purposes. Key features:

- **Sandboxed by default.** No OS access (no filesystem, no raw network, no process control). Embedders can run untrusted user code with confidence.
- **Thread identity.** Every Luau thread carries an identity that determines its permission level. A script loaded from a user's game has fewer permissions than a script loaded from Roblox's core.
- **Resource limits.** Scripts have CPU time budgets, memory limits, instruction counts. Infinite loops get killed.
- **Gradual typing.** Luau extends Lua 5.1 with optional static types, enabling better tooling and runtime safety.
- **Per-script globals.** Scripts cannot leak globals into other scripts in the same game.
- **Backward-compatible with Lua 5.1.** Any Lua 5.1 code runs under Luau.
- **Open source.** Published by Roblox at [github.com/luau-lang/luau](https://github.com/luau-lang/luau) under MIT.

**Omens implication.** Luau is Roblox's equivalent of what Omens needs for user-authored mode scripting. Three paths for Omens:

1. **Embed Luau directly.** Possible — it's open source, MIT, and well-maintained. Would mean Omens modes use Lua, not GDScript, for user-authored scripts. Conflicts with Godot's native GDScript, but Lua is cleanly embeddable.
2. **Build a GDScript sandbox.** Harder than it sounds — Godot doesn't expose script-level sandboxing primitives. Possible via AST walk + API allowlist (see iOS-mode-loading study).
3. **Restrict user-authored modes to data only (no scripting).** Lowest complexity; most constrained expression; data + behavior trees + resource chains.

**Recommendation for Omens v2:** start with option 3 for kid-authored tier, option 2 for community tier, and evaluate option 1 if GDScript sandbox proves unworkable.

### 1.3 Studio + Build (authoring)

Roblox Studio is a free desktop app (Windows, Mac) for creating games. Features:
- 3D scene editor (parts, meshes, terrain, lighting).
- Luau script editor with live-preview.
- Collaborative editing (multiple creators in one session).
- Play-test in-editor without export.
- Direct publish to the Roblox platform.

**Roblox Build** (launched July 2026 on iPhone/iPad) is a mobile-first creation tool, AI-powered — users turn text prompts into playable games. Alpha-tested in New Zealand first.

**Omens implication.** The OMENS Studio roadmap (Constitution Article 22, THE_GUILD.md) is consistent with this pattern. v1.x Scribe track → OMENS Studio Web (browser); v2.x power tier → OMENS Studio Pro (desktop); v3.x → full Roblox Build-equivalent inside the iPhone app.

### 1.4 Platform targets

Roblox runs on nearly everything: iOS, Android, Windows, macOS, Xbox, Meta Quest, PlayStation, and increasingly VR. This is the aspirational endpoint for Omens — not for v2, but on the long horizon.

### 1.5 Governance + moderation

Roblox has:
- Automated content moderation (ML classifiers on upload).
- Human review for flagged content and accounts.
- Age-rating system per experience.
- Parental controls (account restrictions, spend limits, chat filtering).
- Platform-wide trust & safety team.

This is the regulatory scale Omens aspires to reach. For v2, Omens's Guild + Steward process is a smaller analog.

### 1.6 What Omens learns from Roblox

- **Sandboxed-by-default user scripting is non-negotiable** for shipping user-authored code. Luau is the proof.
- **Mobile-first authoring is possible.** Roblox Build on iPhone, July 2026.
- **Platform targets expand over time.** Start where we can land clean (iOS); add more as ready.
- **Moderation is engineering, not just policy.** Automated classifiers at upload; human review for flagged; appeal processes.
- **Platform-owned identity trumps per-game identity.** Readers have Omens identities, not per-mode identities.

## 2. UEFN + Verse (Unreal Editor for Fortnite)

### 2.1 Shape

- Released March 2023.
- Built on Unreal Engine 5.
- Published Fortnite experiences ("islands") — accessible from within Fortnite itself.
- Revenue: Epic's 40% creator payout pool (the direct reference for Omens Constitution Article 13 §13.1).

### 2.2 Verse — a custom scripting language for creators

Epic designed **Verse** specifically for UEFN. Characteristics:

- **Functional-first** (declarative patterns heavily preferred over imperative).
- **Strongly typed, static**.
- **Transactional** — code blocks can be rolled back on failure, enabling cleaner optimistic-concurrency patterns.
- **Novel language design** (influenced by functional-logic languages like Curry and Verse's own research history).
- **Sandboxed by construction** — Verse programs can only call APIs Epic exposes; they cannot escape the VM.

Epic chose Verse over:
- **Blueprints** (visual scripting; Epic deliberately chose not to port Blueprints to UEFN because of scale challenges).
- **C++** (not sandboxable at user scale).
- **Lua** (Epic wanted a language they fully controlled).

**Omens implication.** Epic's willingness to build Verse from scratch signals how important the sandboxing + language-design story is for an engine-as-OS. Omens is a smaller project; Luau (option 1 in §1.2) is a cheaper path than inventing a language. But if Luau turns out not to fit Godot cleanly, Verse is a reminder that building a bespoke language is not unprecedented.

### 2.3 Live-edit sessions

The UEFN signature feature: creators edit in UEFN while test-players run the island in Fortnite. Changes propagate live. This is magical UX and — importantly — distinguishes UEFN from traditional game engines, where you build, export, launch, repeat.

**Omens implication.** Live-edit is a competitive advantage Omens should build. In the OMENS Studio v1.x+ roadmap, live-edit means: Scribe edits a scene; Reader (on another device, logged in with permission) sees changes in real-time. Combined with the real-time editor pattern from The Mirror study, this is a signature feature of a sovereign content platform.

### 2.4 Discovery

Fortnite's Discover tab showcases user-created islands with:
- Featured islands (curated).
- Popular Now (algorithmic).
- By Creator (follows).
- Themed collections.

**Omens implication.** This is the shape of a content-discovery surface Omens eventually needs. For v2, Omens's Library is the primary surface (per-Reader, personal collection); platform-wide discovery is a post-v3.x concern.

### 2.5 What Omens learns from UEFN

- **Custom sandboxed language is justified at scale.** Bespoke languages have design cost; the safety + tooling payoff can be worth it.
- **Live-edit sessions are a UX differentiator.** Prioritize for OMENS Studio.
- **Discovery is a separate product surface from authoring.** Plan for it.
- **40% creator payout is industry benchmark.** Constitution Article 13 §13.1 is correctly calibrated.

## 3. Dreams (Media Molecule / Sony)

### 3.1 Shape

- Launched 2020, PS4 (later PS5).
- Players create games, animations, music, art, poetry — any interactive experience.
- Dreamsurfing — the discovery feed of player creations.
- **No code.** Authoring is 100% visual.
- Playable only on PlayStation; service wound down active development in 2023.

### 3.2 Visual-only authoring

Dreams's defining architectural choice: no scripting language. All authoring is through:

- **Tweakable primitives** (visual nodes that can be inspected/edited in VR or with controller).
- **Logic gadgets** (visual nodes implementing loops, conditionals, timers).
- **Scene composition** (puppeteer characters, sculpt environments, compose scenes).
- **Music + sound** (visual synthesis + sequencer).

A game in Dreams is a graph of connected gadgets, each with tweakable parameters.

### 3.3 Why Dreams is instructive despite shutdown

Dreams proves that **visual-only authoring can go deep**. Entire playable games were created by players without typing a line of code. The limitation is expressiveness — advanced patterns are awkward in visual form.

Dreams also proves the risk: **a platform without code accessible to power users caps out**. The expert tier is where the viral, high-engagement content comes from. Dreams had no equivalent to Roblox's Luau power tier, and this (combined with PlayStation-only) constrained growth.

### 3.4 What Omens learns from Dreams

- **Visual-only is a legitimate tier.** Kid-authored and Scribe tiers should fully support visual authoring (no code).
- **Depth caps without a code tier.** Omens's community tier needs a scripting path; visual-only cannot be the full story.
- **Platform exclusivity caps reach.** iOS-first for Omens is fine; iOS-only would be a Dreams-style mistake. Android, Mac, web, offgrid all need pathways.

## 4. Minecraft (honorable mention)

Minecraft isn't an engine-as-OS in the same sense, but its **modding + resource pack ecosystem** is a parallel pattern:

- Vanilla game is the shell.
- Resource packs are data modifications (textures, sounds).
- Mods (Forge, Fabric) are code modifications.
- Marketplace (Realms, Minecraft Marketplace) is the discovery + economy layer.

Minecraft's architectural lesson: **data-driven mods (resource packs) outnumber code mods by orders of magnitude** because they're accessible to kids. This reinforces Omens's data-first authoring posture for lower tiers.

## 5. Common patterns across all four

| Pattern | Roblox | UEFN | Dreams | Minecraft |
|---|---|---|---|---|
| Sandboxed scripting | ✅ Luau | ✅ Verse | ❌ (none) | ✅ Modding sandbox |
| Visual editing | ✅ | ✅ | ✅ (only) | ✅ (resource packs) |
| Live-edit sessions | ✅ (Studio) | ✅ (UEFN) | ✅ (in-game) | ✅ (creative) |
| Platform-level moderation | ✅ | ✅ | ✅ | ✅ (partial) |
| Platform-wide identity | ✅ | ✅ (Epic) | ✅ (PSN) | ✅ (Microsoft) |
| Creator revenue share | ✅ | ✅ (40%) | ⚠️ (minimal) | ✅ (marketplace) |
| Discovery surface | ✅ | ✅ | ✅ | ✅ |
| Age-gating | ✅ | ✅ | ✅ (PSN) | ✅ |
| Parental controls | ✅ | ✅ | ✅ (PSN) | ✅ |
| iOS native | ✅ | ✅ (play, not UEFN) | ❌ | ✅ |

**All four have visual editing + moderation + identity + discovery + age-gating + parental controls.** Three of four have sandboxed scripting. Three of four have revenue share. iOS is table stakes.

This is the full shape of an engine-as-OS. Omens's Constitution covers most of it; Discovery is the one area not yet fully specified.

## 6. What Omens adopts, adapts, rejects

### 6.1 Adopts

- **Luau as the model for Omens's user-script tier.** Either embed Luau directly, or build a GDScript sandbox with Luau-like constraints (thread identity, no OS, resource limits, per-script globals).
- **Visual-first authoring for lower tiers.** Kid-authored tier is 100% visual; Scribe tier is heavily visual with optional scripting.
- **Live-edit sessions** as a competitive advantage for OMENS Studio.
- **Platform-level identity, moderation, discovery, age-gating, parental controls.** All required.
- **40% creator payout** — Constitution Article 13 is correctly set.
- **Automated classifier at upload + human review for flagged** — the Guild + Scholar review path.

### 6.2 Adapts

- **Studio tiers.** Roblox has desktop Studio + mobile Build; Omens has Studio Web → Studio Pro → in-app Studio over v1.x–v3.x. Same pattern, different pacing.
- **Revenue currency.** Roblox has Robux; UEFN has V-Bucks; Omens has shells. Mechanically similar; semantically: shells are specifically sea-themed and tithe-routed.
- **Platform-wide identity.** Roblox has Roblox ID; UEFN has Epic Games ID; Omens has Olympus-Grid Identity. One-to-one.
- **Discovery.** Roblox has algorithmic home page; Dreams has Dreamsurfing; Omens has the Library (per-Reader) + future canon-wide search (Article 11 §11.3 search endpoint).

### 6.3 Rejects

- **Robux-style purely in-platform currency** without off-ramp. Omens's shells have the 7% tithe baked in and route real money through Plutus; they are not purely synthetic currency.
- **Dreams's no-code-only posture.** Code tier is necessary for expressiveness.
- **Fortnite-style engagement metrics driving discovery.** Omens is pedagogically anchored; kleos (compounding impact) is the metric that drives discovery, not raw engagement.
- **Any attempt to mimic the Roblox-Apple special relationship.** Build strictly within 4.7's letter; do not assume special treatment.
- **Any third-party analytics.** Constitution Article 1 §1.1.9. Non-negotiable.

## 7. What Omens does that none of them do

1. **Classical literature as the organizing canon.** Roblox, UEFN, Dreams, Minecraft are all empty-slate platforms. Omens is literature-anchored. This is the central differentiator.
2. **The 7% tithe baked at the transaction level.** Nobody else compiles generosity into the economy as a load-bearing immutable.
3. **Pantheon AI agents as system services.** Nobody else has mentor LLMs as first-class, pantheon-bounded, memory-persistent AI services.
4. **Cosmos-logos sovereignty by default.** Nobody else ships sealed-envelope AI sovereignty.
5. **AGPL + open source.** Dreams is Sony-closed. UEFN is Epic-closed. Roblox is Roblox-closed. Minecraft is Microsoft-closed. Omens is AGPL — forks are welcome, closures are not.
6. **Offline-first + offgrid-ready.** Every one of the four requires network. Omens works on an airplane, on an offgrid appliance, on a child's device with no connectivity.

These are the Omens differentiators; they are also the reasons Omens exists at all.

## 8. Open questions this study raises

1. **Luau embedding in Godot.** Is there an existing Godot plugin that exposes Luau as a scripting language? If yes, Omens's user-script tier becomes "embed Luau, done." If no, Omens's path is a custom GDScript sandbox or building the embedding. Research required.
2. **Verse's influence on language design.** If Omens goes custom, Verse's transactional semantics are interesting — rollback-on-failure patterns are powerful for user-authored content. Worth reading Epic's Verse docs.
3. **Live-edit over cosmos-logos transport.** How does a Scribe's edit propagate to a live Reader's session? Over the shell's Transport primitive? Through a special editor-channel? Prototype during OMENS Studio design.
4. **Discovery as a separate Article.** Constitution Article 11 covers canon catalog; it does not fully cover Discovery (algorithmic ranking, featured, friends-are-playing, search ranking). Consider adding a dedicated Article in a v0.2 amendment.
5. **Kleos-as-discovery-metric.** Can Omens's kleos (multiplicative impact) be the primary ranking signal for discovery, vs engagement-time? This is both an engineering question (how to measure) and a brand question (what does Omens surface to Readers).
6. **Mobile-first authoring timeline.** Roblox Build arrived in 2026. Omens's roadmap has in-app authoring in v3.x. Is this aggressive enough? Mobile-authoring is becoming table-stakes.

## 9. References

- [Roblox (Wikipedia)](https://en.wikipedia.org/wiki/Roblox)
- [Luau (Wikipedia)](https://en.wikipedia.org/wiki/Luau_(programming_language))
- [Luau on GitHub (open source, MIT)](https://github.com/luau-lang/luau)
- [The Rendering Architecture of Roblox (Pesce, 2021 PDF)](https://enginearchitecture.org/downloads/reac2021_the_rendering_architecture_of_roblox.pdf)
- [Why Roblox Bet on a Custom Engine and Luau (dev.to)](https://dev.to/wlz/why-roblox-bet-on-a-custom-engine-and-luau-the-boring-c-sandbox-behind-85-million-daily-players-21pl)
- [Unreal Editor for Fortnite (Wikipedia)](https://en.wikipedia.org/wiki/Unreal_Editor_for_Fortnite)
- [Why Fortnite Bet on UE5 and Verse (dev.to)](https://dev.to/wlz/why-fortnite-bet-on-unreal-engine-5-and-verse-the-live-testbed-behind-a-platform-not-just-a-29kn)
- [Player to Creator Curriculum Guide: UEFN (Epic Dev Community)](https://dev.epicgames.com/community/learning/tutorials/oW8G/player-to-creator-curriculum-guide-uefn-unreal-editor-for-fortnite)
- [Dreams (Media Molecule) — Wikipedia](https://en.wikipedia.org/wiki/Dreams_(video_game))

---

**Status:** first-pass synthesis. Confirms Omens's platform posture against three precedents, identifies Luau embedding as a high-value Stage 1 investigation, and surfaces Discovery as an under-specified area in the Constitution.
