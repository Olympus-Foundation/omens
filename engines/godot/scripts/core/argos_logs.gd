class_name ArgosLogsService
extends Node


# Autoload: ArgosLogs (I-0439, the log contract; I-0446 item 1).
#
# Forwards this run's log entries to Argos on the Cluster this session uses,
# with the sign-in token the session already holds. An entry is forwarded
# only while all three hold: a session, a Cluster that counts (Clusters), and
# its level at or above the threshold. Entries before that are not sent later.
#
# One write is in flight at a time. It carries every queued entry that fits
# (ArgosLogClient.fit: up to 100, under 256 kB), as one array (I-0492), and
# writes are spaced at least MIN_GAP_SECONDS apart, so omens stays under the
# front door's 60 writes a minute. The queue keeps the newest QUEUE_MAX. An
# entry too large for any write is dropped. A send that fails pauses forwarding for PAUSE_SECONDS, so a Cluster without
# Argos is not asked once per line; what arrives during the pause is counted
# as dropped.
#
# Silent by rule: forwarding is the log's own transport, and the log does not
# narrate it (CLAUDE.md, "The log is for the system"). Only the ready event is
# logged. The counts are read by the "Argos Log" capability.
#
# Memory only: the threshold resets at launch.


const QUEUE_MAX := 256
const PAUSE_SECONDS := 60
const MIN_GAP_SECONDS := 1.1
const OFF := -1

var _client: ArgosLogClient
var _queue: Array[Dictionary] = []
var _sending := false
var _min_level: int = LogService.Level.INFO
var _paused_until_ms: int = 0
var _next_write_ms: int = 0
var _counts := {"sent": 0, "failed": 0, "dropped": 0}
var _last := {"outcome": "", "status": 0, "reason": ""}


func _ready() -> void:
	_client = ArgosLogClient.new(AuthSession.network().post_json, AuthSession.token_provider(),
		AuthSession.request_id_provider())
	Log.log_entry_appended.connect(_on_entry)
	Log.info(&"omens.argos.logs.ready", {"min_level": _level_name(_min_level), "queue_max": QUEUE_MAX})


# The lowest level forwarded (LogService.Level), or OFF.
func set_min_level(level: int) -> void:
	_min_level = level
	if level == OFF:
		_queue.clear()


func min_level() -> int:
	return _min_level


# The Cluster endpoint entries go to now, or "" when none counts.
func target() -> String:
	return Clusters.call_endpoint()


# Counts and the last answer, for the harness.
func status() -> Dictionary:
	var paused := maxi(0, int(ceil((_paused_until_ms - Time.get_ticks_msec()) / 1000.0)))
	return {"min_level": _level_name(_min_level), "target": target(), "queued": _queue.size(),
		"sent": _counts.sent, "failed": _counts.failed, "dropped": _counts.dropped,
		"last_outcome": _last.outcome, "last_status": _last.status, "paused_s": paused}


# Sends one entry now, outside the queue, and returns the client's answer.
func send_now(one: Dictionary) -> Dictionary:
	var r: Dictionary = await _client.send(target(), one)
	_record(r)
	return r


# What an entry becomes on the wire.
static func to_wire(entry) -> Dictionary:
	return ArgosLogClient.entry(entry.level_name(), String(entry.category), entry.props, ArgosLogClient.now_iso())


# ─── Internals ───────────────────────────────────────────────────────────────


func _on_entry(entry) -> void:
	if _min_level == OFF or entry.level < _min_level or target() == "":
		return
	if Time.get_ticks_msec() < _paused_until_ms:
		_counts.dropped += 1
		return
	_queue.append(to_wire(entry))
	if _queue.size() > QUEUE_MAX:
		_queue.pop_front()
		_counts.dropped += 1
	if not _sending:
		_pump()


func _pump() -> void:
	_sending = true
	while not _queue.is_empty():
		var endpoint := target()
		if endpoint == "" or _min_level == OFF:
			_counts.dropped += _queue.size()
			_queue.clear()
			break
		var wait_ms := _next_write_ms - Time.get_ticks_msec()
		if wait_ms > 0 and is_inside_tree():
			await get_tree().create_timer(wait_ms / 1000.0).timeout
			continue
		var n := ArgosLogClient.fit(_queue)
		if n == 0:
			_queue.pop_front()
			_counts.dropped += 1
			continue
		var batch := _queue.slice(0, n)
		_queue = _queue.slice(n)
		_next_write_ms = Time.get_ticks_msec() + int(MIN_GAP_SECONDS * 1000)
		var r: Dictionary = await _client.send_many(endpoint, batch)
		_record(r, n)
		if r.outcome != "sent":
			_counts.dropped += n
			_counts.dropped += _queue.size()
			_queue.clear()
			_paused_until_ms = Time.get_ticks_msec() + PAUSE_SECONDS * 1000
			break
	_sending = false


func _record(r: Dictionary, entries: int = 1) -> void:
	_last = {"outcome": r.outcome, "status": r.status, "reason": r.reason}
	if r.outcome == "sent":
		_counts.sent += entries
	elif r.outcome != "no-cluster" and r.outcome != "signed-out":
		_counts.failed += 1


static func _level_name(level: int) -> String:
	match level:
		LogService.Level.DEBUG: return "DEBUG"
		LogService.Level.INFO: return "INFO"
		LogService.Level.WARN: return "WARN"
		LogService.Level.ERROR: return "ERROR"
	return "OFF"
