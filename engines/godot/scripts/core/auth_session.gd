class_name AuthSessionService
extends Node


# Autoload: AuthSession (Constitution §6.1): the Reader's session with an
# Olympus-Grid node. A fresh access token or "", with a single-flight refresh.
#
# Sign-in goes only to the node that proved itself last in this session
# (IdentityNodes.verified_node()), on that node's own sign-in route. One node
# per session: tokens belong to the node that issued them, so asking a
# different node for a code ends the session held with the first.
#
# Hard Rule 3: nothing caches a token at construction. Callers take
# token_provider() and ask it each time they need a token.
#
# The session is held in memory only. Keeping it across launches waits on the
# Save service and a decision on where a refresh token may rest on each
# platform. Age posture (ChildSafety, §3.2) is not enforced here yet: this is
# the adult account holder's sign-in, reached from the developer harness.
#
# Logs business events (omens.auth.*): outcomes and statuses only. Never the
# address, the code, a token or the identity's id.


# Refresh this long before the token's exp.
const REFRESH_MARGIN_SECONDS := 60
# The shortest automatic refresh interval the harness may set.
const AUTO_REFRESH_MIN_SECONDS := 10

signal _refresh_done

var _http: AuthHttp
var _client: EmailSignIn
var _route: String = ""
var _logout_url: String = ""
var _api_base: String = ""
var _access: String = ""
var _refresh: String = ""
var _expires_at: int = 0
var _pending: Dictionary = {}
var _refreshing := false
var _last_refresh: Dictionary = {}
# 0: refresh automatically REFRESH_MARGIN_SECONDS before exp. N > 0: every N s.
var _auto_every := 0
var _timer: Timer


func _ready() -> void:
	_http = AuthHttp.new()
	add_child(_http)
	_client = EmailSignIn.new(_http.post_json, _new_request_id)
	_timer = Timer.new()
	_timer.one_shot = true
	_timer.timeout.connect(_on_timer)
	add_child(_timer)
	Log.info(&"omens.auth.session.ready", {"surface": EmailSignIn.url_key_for_this_surface(), "persisted": false})


# Asks the verified node to e-mail a sign-in code to this address.
# Returns EmailSignIn.request_code()'s answer, or outcome "no-verified-node".
func request_code(email: String) -> Dictionary:
	var node := IdentityNodes.verified_node()
	if node.is_empty() or str(node.get("auth_path", "")) == "":
		Log.warn(&"omens.auth.email.code", {"outcome": "no-verified-node"})
		return {"outcome": "no-verified-node", "status": 0, "reason": "run the node handshake first"}
	var route := EmailSignIn.route(str(node.endpoint), str(node.auth_path), EmailSignIn.url_key_for_this_surface())
	if signed_in() and route != _route:
		_end_session("node-changed")
	var r: Dictionary = await _client.request_code(route, email)
	_pending = {}
	if r.outcome == "code-sent":
		_pending = {"route": route, "request_id": r.request_id,
			"logout_url": EmailSignIn.logout_url(str(node.endpoint), str(node.auth_path)),
			"api_base": EmailSignIn.api_base(str(node.endpoint), str(node.auth_path))}
	return r


# Whether a code was requested in this session and not yet used.
func has_pending_code() -> bool:
	return not _pending.is_empty()


# Trades the e-mailed code for a session.
func verify_code(code: String) -> Dictionary:
	if _pending.is_empty():
		Log.warn(&"omens.auth.email.verify", {"outcome": "no-code-requested"})
		return {"outcome": "no-code-requested", "status": 0, "account_status": "", "reason": "request a code first"}
	var r: Dictionary = await _client.verify_code(str(_pending.route), str(_pending.request_id), code)
	if r.outcome == "signed-in":
		_route = str(_pending.route)
		_logout_url = str(_pending.logout_url)
		_api_base = str(_pending.api_base)
		_pending = {}
		_hold(r)
		Log.info(&"omens.auth.session.established", {"account_status": r.account_status,
			"expires_in_s": _expires_at - _now(), "next_refresh_in_s": next_refresh_in()})
	return r


func signed_in() -> bool:
	return _access != ""


# Seconds until the access token expires; 0 when signed out.
func expires_in() -> int:
	return max(0, _expires_at - _now()) if signed_in() else 0


# A fresh access token, or "" when there is no session or refresh fails.
# Concurrent callers share one refresh. Only the node's refusal ends the
# session; when the node cannot be reached the session is kept and "" is
# returned this time.
func access_token() -> String:
	if _access == "":
		return ""
	if _expires_at == 0 or _now() < _expires_at - REFRESH_MARGIN_SECONDS:
		return _access
	var r: Dictionary = await _refresh_once("expiry")
	return _access if r.outcome == "signed-in" else ""


# Refreshes now, whatever the token's age. Same shape as
# EmailSignIn.refresh(), or outcome "signed-out" with no session.
func refresh_now() -> Dictionary:
	if not signed_in():
		return {"outcome": "signed-out", "status": 0, "reason": "no session", "expires_at": 0}
	return await _refresh_once("manual")


# Sets the automatic refresh: 0 refreshes REFRESH_MARGIN_SECONDS before the
# token expires (the default); N refreshes every N seconds (at least
# AUTO_REFRESH_MIN_SECONDS), so the refresh can be watched in the log.
func set_auto_refresh(every_seconds: int) -> void:
	_auto_every = 0 if every_seconds <= 0 else max(AUTO_REFRESH_MIN_SECONDS, every_seconds)
	_schedule()
	Log.info(&"omens.auth.session.auto_refresh", {"every_s": _auto_every, "next_in_s": next_refresh_in()})


func auto_refresh_every() -> int:
	return _auto_every


# Seconds until the next automatic refresh; -1 when none is scheduled.
func next_refresh_in() -> int:
	return int(ceil(_timer.time_left)) if not _timer.is_stopped() else -1


# What callers hold instead of a token (Hard Rule 3).
func token_provider() -> Callable:
	return access_token


# The API base of the node this session signed in to (<...>/v1), or "" when
# signed out. Tokens belong to that node, so signed-in reads go there.
func api_base() -> String:
	return _api_base


# The road that carries the token: signed-in reads use its get_json().
func network() -> AuthHttp:
	return _http


# Correlation ids for signed-in reads, from the same source as sign-in's.
func request_id_provider() -> Callable:
	return _new_request_id


# Revokes both tokens on the node, then forgets them. The session ends here
# even when the node cannot be reached.
func sign_out() -> void:
	if signed_in() and _logout_url != "":
		await _client.logout(_logout_url, _access, _refresh)
	if signed_in() or has_pending_code():
		_end_session("signed-out")


# ─── Internals ───────────────────────────────────────────────────────────────


# One refresh at a time; callers that arrive during it share its answer.
func _refresh_once(trigger: String) -> Dictionary:
	if _refreshing:
		await _refresh_done
		return _last_refresh
	_refreshing = true
	var r: Dictionary = await _client.refresh(_route, _refresh, trigger)
	if r.outcome == "signed-in":
		_hold(r)
	elif r.outcome == "refused":
		_end_session("refresh-refused")
	else:
		_schedule()
	_last_refresh = r
	_refreshing = false
	_refresh_done.emit()
	return r


func _on_timer() -> void:
	if signed_in():
		await _refresh_once("timer")


# The next automatic refresh, from the interval or the token's exp.
func _schedule() -> void:
	_timer.stop()
	if not signed_in():
		return
	var wait := _auto_every
	if wait <= 0:
		if _expires_at == 0:
			return
		wait = max(1, _expires_at - REFRESH_MARGIN_SECONDS - _now())
	_timer.start(float(wait))


func _hold(r: Dictionary) -> void:
	_access = str(r.access_token)
	if str(r.refresh_token) != "":
		_refresh = str(r.refresh_token)
	_expires_at = int(r.expires_at)
	_schedule()


func _end_session(why: String) -> void:
	_access = ""
	_refresh = ""
	_expires_at = 0
	_pending = {}
	_route = ""
	_logout_url = ""
	_api_base = ""
	if _timer != null:
		_timer.stop()
	Log.info(&"omens.auth.session.ended", {"why": why})


func _now() -> int:
	return int(Time.get_unix_time_from_system())


# A correlation id, 16 lowercase hex. Not gameplay randomness, so not
# RngService; from the platform's cryptographic source (Hard Rule 4).
func _new_request_id() -> String:
	return Crypto.new().generate_random_bytes(8).hex_encode()
