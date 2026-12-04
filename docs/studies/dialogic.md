# Study — Dialogic (Godot dialogue plugin)

**Subject:** [Dialogic 2](https://github.com/dialogic-godot/dialogic) — a mature Godot 4 plugin for dialogue systems, visual novels, and character management. 6,204 stars, MIT, last push 2026-11-19, Godot 4.5+.
**Studied:** 2026-12-03
**Study author:** Claude (alchemisthomer agent), Stage 0 R&D
**Why we study it:** Dialogic is (a) directly relevant as the underlying engine for Dialogic-category modes per Constitution Article 7.1 (Reader, text adventure, Ren'Py-style modes), and (b) the clearest reference for a mature Godot plugin architecture — a pattern Omens's shell can adopt wholesale for kernel services and mode-family plugins.

---

## TL;DR — three findings that shape Omens

1. **The plugin pattern is the right shape for Omens's shell.** Dialogic's `plugin.gd` entry (`EditorPlugin` subclass) + autoload singleton + editor UI panel + inspector plugin + export plugin is a well-worn Godot pattern. Omens's shell kernel services (Article 6) should be structured the same way, with each kernel service as its own addon-style plugin registered at project boot.
2. **"Modules" as a pattern inside a plugin is a strong model for Omens's optional capabilities.** Dialogic has **28 modules** (Audio, Background, Call, Character, Choice, Condition, Glossary, History, Jump, LayeredPortrait, Save, Settings, Signal, Style, Text, TextInput, Variable, Voice, Wait, ...). Each module is a self-contained feature. Omens's mode families, canon-catalog features, cutscene renderers, and AI-agent adapters should follow this pattern.
3. **Resource-as-event is how user-authored dialogue timelines work, no scripting.** Every event in a timeline is a Godot `Resource` subclass. A Scribe authoring a timeline is editing `.tres` files via the Dialogic editor. This directly validates Constitution Article 17's and the iOS-mode-loading study's "data-only" tier for kid-authored modes — content without code, safe on iOS without sandbox concerns.

---

## 1. Dialogic at a glance

Dialogic is a Godot addon that turns the engine into a dialogue-and-visual-novel authoring environment. It provides:

- **Timelines** — sequences of events that control narrative flow.
- **Characters** — named entities with portraits and attributes.
- **Events** — Godot Resources representing discrete narrative beats (say text, play sound, offer choice, set variable, wait, etc.).
- **Visual editor** — a dock panel inside the Godot editor for authoring timelines without code.
- **Runtime API** — the `Dialogic` autoload exposes methods to start/stop/control timelines in a game.
- **Save/Load** — built-in state persistence.
- **Modules** — a modular architecture of 28 feature packs.

The use cases Dialogic serves: **visual novels, RPGs with rich dialogue, interactive fiction, educational dialogues**. Each of these maps directly to an Omens mode-category (Article 7.1) — Reader, Dialogic, and (indirectly) Tutor modes.

## 2. Repository structure

```
dialogic/
├── addons/dialogic/
│   ├── plugin.cfg                  ← Godot plugin manifest
│   ├── plugin.gd                   ← EditorPlugin entry point
│   ├── export_plugin.gd            ← custom export behavior
│   ├── Core/                       ← runtime engine
│   │   ├── DialogicGameHandler.gd  ← THE autoload — the public API
│   │   ├── Dialogic_Subsystem.gd   ← base class for subsystems
│   │   ├── DialogicResourceUtil.gd ← resource loading
│   │   ├── DialogicUtil.gd         ← misc helpers
│   │   ├── index_class.gd          ← resource index
│   │   └── save_state.gd           ← save/load
│   ├── Editor/                     ← editor UI panel
│   ├── Resources/                  ← Resource subclass definitions
│   ├── Modules/                    ← 28 feature modules (next section)
│   └── Example Assets/             ← fonts, portraits, sounds
└── Tests/Unit/                     ← gdUnit4 unit tests, run on every PR
```

## 3. The 28 modules

Dialogic's modular architecture — each module is a self-contained feature:

| Category | Modules |
|---|---|
| **Content** | Text, TextInput, Audio, Background, Choice, Comment, Voice |
| **Flow control** | Condition, Jump, Wait, WaitInput, End, Signal |
| **Characters** | Character, HighlightPortrait, LayeredPortrait |
| **State** | Variable, Save, History, Glossary |
| **Appearance** | Style, StyleEditor, DefaultLayoutParts |
| **Integration** | Call, Clear, Core, Settings |

Each module typically contains:
- The Resource subclass(es) defining its event(s)
- An editor UI script for authoring the event in the timeline editor
- Runtime behavior when the event fires

**Adding a new event is a new module directory.** No core changes.

**Omens implication:** this is a precise analog for how Omens should structure optional capabilities. Example mode-family plugins:

```
omens-shell/
├── Core/
│   ├── ShellHandler.gd             ← autoload, the public shell API
│   ├── ShellService.gd             ← base class for kernel services (like Dialogic_Subsystem.gd)
│   ├── ...
├── Modules/
│   ├── Auth/                       ← AuthSession
│   ├── Transport/                  ← Multiplayer primitive
│   ├── AgentBridge/                ← Pantheon routing
│   ├── CanonCatalog/
│   ├── CutscenePlayer/
│   ├── Wallet/
│   ├── Provenance/
│   ├── LibraryHub/
│   └── ... (one per kernel service + per optional capability)
```

Adding a new shell capability = new Modules/ subdirectory + Resource definitions + runtime hook. The shell stays coherent as features multiply.

## 4. The plugin entry pattern

From `plugin.gd`:

```gdscript
@tool
extends EditorPlugin

const PLUGIN_NAME := "Dialogic"
const PLUGIN_HANDLER_PATH := "res://addons/dialogic/Core/DialogicGameHandler.gd"

func _enter_tree() -> void:
    add_autoload_singleton(PLUGIN_NAME, PLUGIN_HANDLER_PATH)
    editor_view = MainPanel.instantiate()
    EditorInterface.get_editor_main_screen().add_child(editor_view)
    _make_visible(false)

    var export_plugin: EditorExportPlugin = load(EDITOR_EXPORT_PLUGIN).new()
    add_export_plugin(export_plugin)

    inspector_plugin = load(PLUGIN_INSPECTOR_PATH).new()
    add_inspector_plugin(inspector_plugin)

func _exit_tree() -> void:
    editor_view.queue_free()
    remove_inspector_plugin(inspector_plugin)
```

Four things an addon can register:

1. **Autoload singleton** — persists across scene changes; provides the public API.
2. **Editor main-screen panel** — a dockable UI tab in the Godot editor.
3. **Export plugin** — hooks into Godot's export pipeline to include/exclude files, transform assets, inject metadata.
4. **Inspector plugin** — custom property editors in the Godot inspector for specific Resource types.

**Omens implication:** the Omens shell plugin uses all four. The shell's main-screen panel is the Library-Hub-at-dev-time view; the autoload is the shell service surface; the export plugin ensures signed-mode packs ship correctly; the inspector plugin surfaces custom editors for canon JSON, Reader models, and mode manifests.

## 5. Resource-as-event (the user-authoring pattern)

Every Dialogic event is a subclass of `DialogicEvent` (which extends Godot's `Resource`). A Timeline is literally an array of these Resources. Users author timelines by:

1. Opening the Dialogic timeline editor dock.
2. Dragging event tiles onto the timeline.
3. Configuring each event in the inspector (text to say, character to show, variable to set, etc.).
4. Saving — produces a `.dtl` (Dialogic Timeline) file, which is a Godot Resource.

**At runtime,** Dialogic iterates through the timeline array, calling each event's `_execute()` method in order.

**Why this pattern matters for Omens on iOS:**

- A user-authored mode can be a `.tres` file (array of Resources) containing no scripts.
- Loading at runtime is just `ResourceLoader.load("user://modes/odyssey-custom.tres")`.
- Apple cannot object — it's data, same as a JSON config.
- The mode's behavior is 100% defined by the shell's interpretation of the Resources.

This is the **data-only mode tier** from the iOS-mode-loading study — Dialogic shows how mature the pattern can get. Omens can lift the Resource-as-event design wholesale.

**Trade-off:** adding a new mode primitive (a new kind of mode behavior) requires engine code. Users can compose existing primitives arbitrarily but can't invent new ones. This is correct for kid-authored tier; higher tiers can relax.

## 6. The Subsystem base class

Dialogic's `Dialogic_Subsystem.gd` is the base class for services the `DialogicGameHandler` composes. Examples: `TextSubsystem`, `AudioSubsystem`, `VariableSubsystem`, `SaveSubsystem`. Each subsystem:

- Has a `_ready()` hook called after the game handler initializes.
- Can register for events (via `DialogicGameHandler.event_handler`).
- Exposes its own public API for mode scripts to use.

**Omens implication:** Shell kernel services (Constitution Article 6) should inherit from a common base — `ShellService.gd` — with a lifecycle (`_boot`, `_ready_for_mode`, `_mode_exit`, `_shutdown`) and a standard observability contract (every service emits structured logs under its own category).

## 7. Testing discipline

Dialogic uses **gdUnit4** for CI:

- Tests live in `Tests/Unit/` (hierarchy mirrors `addons/dialogic/`).
- Every push and PR runs the test suite.
- Adding a feature without a test is friction at review.

This is the Godot community's standard test framework. **Omens should adopt gdUnit4.** The Constitution's Article 20 hard-rule stance on CI + tests implies this; Dialogic is the model.

## 8. Private vs public API convention

From the Dialogic README:

> "All methods and variables in the Dialogic 2 source code prefixed with an underscore (`_`) are considered private... Public methods and variables can be found in our Class Reference."

Underscore-prefix = private = unstable. Omens should follow the same convention, and expose public API through a generated class reference (per-release published).

## 9. What Omens borrows

1. **The plugin architecture** — `EditorPlugin` subclass registering autoload + editor UI + export plugin + inspector plugin. The Omens shell IS a plugin of this shape.
2. **The Modules pattern** — 28 self-contained feature modules inside one addon. Omens's kernel services and optional capabilities structure identically.
3. **Resource-as-event / Resource-as-data** — user-authored content as `.tres` files containing arrays of typed Resources. This is the data-only mode tier (Constitution Article 7 §7.8 + iOS-mode-loading study).
4. **Subsystem base class** — shared lifecycle + observability for kernel services.
5. **Private/public API discipline** — underscore-prefix for private; published class reference for public.
6. **gdUnit4 testing** — Godot community standard; required for Omens CI.
7. **Dialogic itself as a dependency for Dialogic-category Omens modes** — the Reader mode (book reader with mentor-margin dialogue) and the text adventure mode can both be built on top of Dialogic directly, with Omens providing the shell+mentor integration layer.

## 10. What Omens does differently

1. **Multiplayer awareness from day 1.** Dialogic is single-player. Omens's Dialogic-category modes need MP shape baked into the Timeline / Event layer. Potential: wrap Dialogic's TextSubsystem with an "MP-synced text" Resource that emits over Transport.
2. **Canon-anchored events.** Omens events may reference `canon://` URIs (book, chapter, scene, hero). Dialogic has no canon layer; Omens plugs one in via a `CanonEvent` extending `DialogicEvent`.
3. **Mentor AI as a first-class event type.** A Dialogic event today says "character X speaks this text." An Omens event may say "mentor <god> speaks," routing through AgentBridge to Mnemosyne-backed LLM.
4. **Sovereignty — no analytics.** Dialogic is clean on this (no analytics by default); just ensure any future Dialogic additions don't bring telemetry.
5. **Kid-contributor safety.** Dialogic's event authoring is powerful; Omens's kid-authored tier constrains it to a subset (no raw script events, no arbitrary API calls, no cross-mode effects without Guild review).

## 11. Integration sketch

For the Reader mode (Dialogic-category, first-ship candidate), the integration looks like:

```
Omens Shell
├── Core/
├── Modules/
│   ├── AgentBridge/
│   ├── CanonCatalog/
│   ├── Transport/
│   ├── ...
└── modes/
    └── book-reader/
        ├── manifest.json                   ← mode manifest (Article 7.2)
        ├── scripts/
        │   └── BookReaderMode.gd           ← mode entry controller
        ├── events/
        │   ├── CanonQuoteEvent.gd          ← subclass of DialogicEvent, renders source-text quote with attribution
        │   ├── MentorWhisperEvent.gd        ← routes through AgentBridge; displays mentor's annotation in the margin
        │   └── ReaderTurnPageEvent.gd      ← user-tap-driven progression
        ├── timelines/
        │   └── (per-chapter timeline .dtl files, authored by Scribes)
        └── addons/dialogic/                 ← vendored Dialogic 2 plugin, or installed via project setting
```

The mode's timelines are authored in the Dialogic editor. At runtime, the mode entry controller loads the current chapter's timeline, runs it through Dialogic's game handler, and intercepts canon/mentor events to route to Omens's shell services.

This gives:
- **Scribe-level authoring** via Dialogic's visual editor (no code required).
- **Shell integration** via custom Omens event types.
- **Reusable at scale** — every Dialogic-category mode follows this pattern.

## 12. Open questions

1. **Vendoring Dialogic vs linking.** Does Omens vendor Dialogic into the `addons/` directory (frozen version, reproducible) or install via Godot's AssetLib (updatable)? Lean: vendor at a known tag; update deliberately.
2. **Dialogic's state machine composition with Omens modes.** If a mode uses Dialogic for dialogue AND has non-dialogue gameplay, how do the two state machines compose? Dialogic handles the dialogue sub-loop; the mode orchestrates the parent loop. Clean composition pattern to validate in Stage 1 prototype.
3. **i18n and Dialogic.** Dialogic supports translations via Godot's standard translation system. Omens's source-text fidelity rule (Article 11 §11.2) requires more — quotes are retrieved from attributed translations, never translated by the i18n system. Dialogic needs an extension layer for this.
4. **MP sync of dialogue state.** When two Readers are co-reading a chapter, whose "turn page" tap advances both? Shared cursor? Authority model? Resolve during the Stage 3 Book Reader mode spike.

## 13. References

- [Dialogic 2 repository](https://github.com/dialogic-godot/dialogic) — MIT, Godot 4.5+
- [Dialogic documentation](https://docs.dialogic.pro/)
- [Dialogic class reference](https://docs.dialogic.pro/class_index.html)
- [Dialogic getting-started guide](https://docs.dialogic.pro/getting-started.html#1-installation--activation)
- [DeepWiki — Dialogic documentation deep-dive](https://deepwiki.com/dialogic-godot/documentation)
- [gdUnit4 testing framework](https://github.com/MikeSchulze/gdUnit4)
- [Best Godot Dialogue Systems in 2026 (comparison)](https://storyflow-editor.com/blog/best-godot-dialogue-systems/)

---

**Status:** first-pass study. Validates the plugin + modules pattern for Omens's shell architecture and the Resource-as-event pattern for user-authored content. Dialogic is a strong candidate as the underlying engine for Dialogic-category Omens modes.
