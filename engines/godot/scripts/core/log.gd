class_name LogService
extends Node


signal log_entry_appended(entry)
# The in-memory ring was cleared (views showing it clear too).
signal cleared


enum Level { DEBUG, INFO, WARN, ERROR }


class Entry extends RefCounted:
	var level: int
	var category: StringName
	var props: Dictionary
	var timestamp_ms: int

	func _init(level_: int, category_: StringName, props_: Dictionary, timestamp_: int) -> void:
		level = level_
		category = category_
		props = props_
		timestamp_ms = timestamp_

	func level_name() -> String:
		match level:
			LogService.Level.DEBUG: return "DEBUG"
			LogService.Level.INFO: return "INFO"
			LogService.Level.WARN: return "WARN"
			LogService.Level.ERROR: return "ERROR"
		return "???"

	func to_oneline() -> String:
		var props_str := ""
		for key in props:
			props_str += " " + String(key) + "=" + str(props[key])
		return "%s %s%s" % [level_name(), category, props_str]


const _RING_MAX: int = 2048

const _SENSITIVE_KEY_PATTERNS: Array[String] = [
	"token", "jwt", "api_key", "apikey", "authorization", "secret", "password", "bearer"
]
const _EMAIL_KEYS: Array[String] = [
	"email", "user_email", "reader_email"
]


var _ring: Array = []
var _emitting: bool = false


func _ready() -> void:
	info(&"omens.log.service.ready", {"ring_max": _RING_MAX, "version": "0.1"})


func debug(category: StringName, props: Dictionary = {}) -> void:
	_emit(Level.DEBUG, category, props)


func info(category: StringName, props: Dictionary = {}) -> void:
	_emit(Level.INFO, category, props)


func warn(category: StringName, props: Dictionary = {}) -> void:
	_emit(Level.WARN, category, props)


func error(category: StringName, props: Dictionary = {}) -> void:
	_emit(Level.ERROR, category, props)


func recent(n: int = 100) -> Array:
	var start: int = max(0, _ring.size() - n)
	return _ring.slice(start)


# Clears the in-memory ring that the harness and the overlay show. The log
# file on disk (EOS-1) is untouched. Deliberately no log event: clearing is a
# dev tool's act, and dev tools do not narrate themselves into the log (see
# CLAUDE.md, "The log is for the system").
func clear() -> void:
	_ring.clear()
	cleared.emit()


# The ring as plain text, one entry per line, already redacted: a header with
# the time of export, then "+<ms since start> LEVEL category key=value ...".
func export_text() -> String:
	var lines := PackedStringArray()
	lines.append("# Omens log export · %s · %d entries" % [Time.get_datetime_string_from_system(true), _ring.size()])
	for entry in _ring:
		lines.append("+%dms %s" % [entry.timestamp_ms, entry.to_oneline()])
	return "
".join(lines) + "
"


func _emit(level: int, category: StringName, props: Dictionary) -> void:
	var safe_props := _redact(props)
	var entry := Entry.new(level, category, safe_props, Time.get_ticks_msec())
	_ring.append(entry)
	if _ring.size() > _RING_MAX:
		_ring.pop_front()
	print(entry.to_oneline())
	# Re-entrancy guard: if a signal subscriber calls back into Log.*, the entry is still
	# recorded (ring + stdout above) but we do NOT re-emit the signal. Prevents the classic
	# observer-pattern infinite recursion. Subscribers may log freely without worrying.
	if _emitting:
		return
	_emitting = true
	log_entry_appended.emit(entry)
	_emitting = false


func _redact(props: Dictionary) -> Dictionary:
	var out := {}
	for key in props:
		var key_lower := String(key).to_lower()
		if _is_sensitive_key(key_lower):
			out[key] = "***"
		elif _is_email_key(key_lower):
			out[key] = _domain_only(String(props[key]))
		else:
			out[key] = props[key]
	return out


func _is_sensitive_key(k: String) -> bool:
	for pattern in _SENSITIVE_KEY_PATTERNS:
		if k.contains(pattern):
			return true
	return false


func _is_email_key(k: String) -> bool:
	for pattern in _EMAIL_KEYS:
		if k == pattern:
			return true
	return false


func _domain_only(email: String) -> String:
	var at_idx := email.find("@")
	if at_idx < 0:
		return "***"
	return "***@" + email.substr(at_idx + 1)
