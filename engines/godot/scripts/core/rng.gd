class_name RngService
extends Node


# Named streams, each seeded deterministically from a session seed + stream name.
# Replay: capture session_seed from the boot event, call set_session_seed() to replay.
#
# Hard Rule 4 (Constitution Article 20 §20.1, GDScript idiom per ADR-005):
#   All randomness in Omens routes through here. No direct randi()/randf()/
#   RandomNumberGenerator.new() outside scripts/core/rng.gd.


var _streams: Dictionary = {}
var _session_seed: int = 0


func _ready() -> void:
	_session_seed = _derive_session_seed()
	Log.info(&"omens.rng.service.ready", {
		"session_seed": _session_seed,
		"version": "0.1",
	})


func stream(name: StringName) -> RandomNumberGenerator:
	if not _streams.has(name):
		var rng := RandomNumberGenerator.new()
		rng.seed = _derive_stream_seed(name)
		_streams[name] = rng
	return _streams[name]


func get_session_seed() -> int:
	return _session_seed


func set_session_seed(seed: int) -> void:
	_session_seed = seed
	_streams.clear()
	Log.info(&"omens.rng.session_seed.set", {"session_seed": seed})


func _derive_session_seed() -> int:
	# Non-deterministic default from wall clock. Tests / replay override via set_session_seed().
	return int(Time.get_unix_time_from_system() * 1000.0) ^ Time.get_ticks_usec()


func _derive_stream_seed(name: StringName) -> int:
	# Stable, cheap, non-cryptographic. Each stream independent within a session.
	var name_hash := String(name).hash()
	return _session_seed ^ ((name_hash << 1) | 1)
