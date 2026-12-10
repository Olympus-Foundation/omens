class_name CapabilityContext
extends RefCounted


# Passed to Capability.run_async(). The capability uses this context to:
#   - Log structured events tagged with the capability id (harness can filter by capability).
#   - Report progress via a signal the harness can display.
#   - Signal completion via done(result) or fail(error_message).
#
# One context per run. Multiple runs of the same capability produce separate contexts.


signal progress_updated(message: String)
signal finished(result)


var _capability_id: StringName
var _started_at_ms: int


func _init(capability_id: StringName) -> void:
	_capability_id = capability_id
	_started_at_ms = Time.get_ticks_msec()


func capability_id() -> StringName:
	return _capability_id


func started_at_ms() -> int:
	return _started_at_ms


# Structured logging — each entry is tagged with _cap so the harness can filter
# all log output emitted during this capability's run.


func log_info(category: StringName, props: Dictionary = {}) -> void:
	Log.info(category, _tag(props))


func log_warn(category: StringName, props: Dictionary = {}) -> void:
	Log.warn(category, _tag(props))


func log_error(category: StringName, props: Dictionary = {}) -> void:
	Log.error(category, _tag(props))


func log_debug(category: StringName, props: Dictionary = {}) -> void:
	Log.debug(category, _tag(props))


func _tag(props: Dictionary) -> Dictionary:
	var out := props.duplicate()
	out["_cap"] = _capability_id
	return out


# Progress + completion.


func progress(message: String) -> void:
	progress_updated.emit(message)


func done(result) -> void:
	# Overwrite the convenience-constructor timestamps with the real run bounds.
	result.started_at_ms = _started_at_ms
	result.finished_at_ms = Time.get_ticks_msec()
	finished.emit(result)


func fail(error: String) -> void:
	done(CapabilityResult.fail(error))
