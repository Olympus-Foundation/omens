# `scripts/capabilities/` — Capability implementations

Every `.gd` file in this directory that extends `Capability` (`scripts/core/capability.gd`) is **auto-registered on boot** by the `Capabilities` autoload (`scripts/core/capability_registry.gd`).

No per-capability UI code is needed — the harness builds the form from each capability's `parameter_schema()` and displays results from its `CapabilityResult`.

## To add a new capability

1. Create `<category>_<name>.gd` here (e.g., `auth_login_email.gd`).
2. `extends Capability`, override `id()`, `display_name()`, `category()`, `description()`, `parameter_schema()`, and `run_async(params, context)`.
3. Must eventually call `context.done(result)` or `context.fail(error)` or the harness waits forever.
4. Save → the registry picks it up on next boot (or editor reimport).
5. Validate via EOS-1: run headless, confirm the capability appears in `omens.registry.capability.registered` boot events.

## Conventions

- **File naming:** `<category>_<snake_name>.gd` (e.g., `pantheon_athena_chat.gd`). The filename is not load-bearing — the `id()` return is.
- **ID naming:** `&"<category>.<dot.separated.name>"` matching `category()` as the prefix (e.g., `&"pantheon.athena.chat"`).
- **Category:** lowercase StringName matching the top-level grouping in the harness tree (`&"auth"`, `&"grid"`, `&"pantheon"`, `&"feedback"`, `&"scene"`, `&"3d"`, `&"multiplayer"`, `&"meta"`, `&"misc"`).
- **No state between runs** unless strictly necessary. If you cache (e.g., an HTTP client), make it explicit.

## What this directory is NOT

- Not a place for helper files that aren't capabilities. Put those in `scripts/core/` or a feature-specific subdirectory.
- Not a place for scene files or resources. Those live in `scenes/` and `assets/`.
