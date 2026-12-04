class_name CapabilityResult
extends RefCounted


# Immutable record of a single capability execution.
# Produced by the capability's run_async via CapabilityContext.done(result).


enum Status { PASS, FAIL, PARTIAL, UNKNOWN }


var status: Status
var started_at_ms: int
var finished_at_ms: int
var data: Dictionary
var error: String


func _init(
	status_: Status,
	started_: int,
	finished_: int,
	data_: Dictionary = {},
	error_: String = ""
) -> void:
	status = status_
	started_at_ms = started_
	finished_at_ms = finished_
	data = data_
	error = error_


func duration_ms() -> int:
	return finished_at_ms - started_at_ms


func status_name() -> String:
	match status:
		Status.PASS: return "PASS"
		Status.FAIL: return "FAIL"
		Status.PARTIAL: return "PARTIAL"
		Status.UNKNOWN: return "UNKNOWN"
	return "???"


# Convenience constructors. Timestamps are placeholders that CapabilityContext.done()
# overwrites with the actual run bounds — so callers can do CapabilityResult.pass_({...})
# without having to thread timestamps through themselves.


static func pass_(data: Dictionary = {}) -> CapabilityResult:
	var now := Time.get_ticks_msec()
	return CapabilityResult.new(Status.PASS, now, now, data, "")


static func fail(error: String, data: Dictionary = {}) -> CapabilityResult:
	var now := Time.get_ticks_msec()
	return CapabilityResult.new(Status.FAIL, now, now, data, error)


static func partial(data: Dictionary, note: String = "") -> CapabilityResult:
	var now := Time.get_ticks_msec()
	return CapabilityResult.new(Status.PARTIAL, now, now, data, note)
