class_name Capability
extends RefCounted


# Base class for all kernel capabilities. Concrete capabilities extend this and
# override the identity + parameter_schema + run_async methods.
#
# Design discipline:
#   - A capability has NO state about any single run. Run state lives in the
#     CapabilityContext passed to run_async. One capability instance, many runs.
#   - A capability MAY hold cross-run state (e.g., cached HTTP client).
#   - A capability MUST eventually call ctx.done(result) or ctx.fail(error).
#   - A capability's id() is the stable key. If you rename, you break the registry
#     lookup, the log filter, and any stored run history.
#
# The harness auto-generates UI from parameter_schema(). A new capability landing
# in scripts/capabilities/ shows up automatically; no UI code to write per capability.


# ─── Identity ────────────────────────────────────────────────────────────────


func id() -> StringName:
	return &""


func display_name() -> String:
	return ""


func category() -> StringName:
	return &"misc"


func description() -> String:
	return ""


# ─── Input schema ────────────────────────────────────────────────────────────


# Returns an array of parameter descriptors. Each descriptor is a Dictionary with:
#   name     : StringName  — parameter key in the params Dictionary passed to run_async
#   type     : int         — one of TYPE_STRING, TYPE_INT, TYPE_FLOAT, TYPE_BOOL, TYPE_ARRAY
#   default  : Variant     — value used when the harness form is unfilled; must match type
#   required : bool        — if true, harness disables Run button until this param has a value
#   hint     : String      — tooltip in the harness form; one line
#   choices  : Array       — OPTIONAL; if present, harness renders an OptionButton
#   multiline: bool        — OPTIONAL; TYPE_STRING only; harness renders a multi-line box
func parameter_schema() -> Array[Dictionary]:
	return []


# ─── Execution ───────────────────────────────────────────────────────────────


# Override. Params are already validated against parameter_schema() by the registry
# before this is called. The capability MUST eventually call ctx.done(result) or
# ctx.fail(error) — otherwise the harness waits forever.
func run_async(_params: Dictionary, context) -> void:
	push_error("Capability.run_async not implemented by: " + String(id()))
	context.fail("Not implemented")


# ─── Advisory metadata (not enforced in v2; used by harness + future composition) ─


func requires_network() -> bool:
	return false


func dependencies() -> Array[StringName]:
	return []
