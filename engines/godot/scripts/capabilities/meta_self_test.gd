class_name MetaSelfTestCapability
extends Capability


# Unconditional PASS. Proves the kernel pipeline is wired end-to-end:
# file discovery → registration → dispatch → context → completion signal → result.
# Also useful as a boot-time smoke check — if this ever stops returning PASS,
# the kernel itself is broken.


func id() -> StringName:
	return &"meta.self_test"


func display_name() -> String:
	return "Self-test (unconditional PASS)"


func category() -> StringName:
	return &"meta"


func description() -> String:
	return "Returns PASS without doing anything. If this ever fails, the kernel is broken."


func run_async(_params: Dictionary, context) -> void:
	context.log_info(&"meta.self_test.running", {})
	context.done(CapabilityResult.pass_({"ok": true, "message": "self-test green"}))
