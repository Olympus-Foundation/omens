class_name EmailSignIn
extends RefCounted


# E-mail sign-in against an Olympus-Grid node: the same wire the Guardians of
# Olympus and Agent web clients use (iris), with an e-mailed code the Reader
# types. No new route on the node.
#
#   route = <node endpoint> + <auth path from the node's manifest> + "/" + <url key>
#   POST route/email/link/request        {email}            → a code is e-mailed
#   POST route/email/link/verify         {code, requestId}  → access + refresh token
#   POST route/token/session/refresh     {refreshToken}     → a fresh pair
#   POST <api>/auth/logout               {refreshToken}     → both tokens revoked
#        (x-user-identity: the access token, no Bearer prefix)
#
# The url key names the surface of the Guardians of Olympus app: "guardians"
# (native: iOS, desktop) or "guardians-web" (web). One ApplicationProfile
# spans both; the node stamps the surface on the token it issues.
#
# The network and the request id are injected, so every path runs without a
# node:
#   send       : func(url, headers: Dictionary, body: Dictionary) -> {ok, status, body, headers, cause}
#   request_id : func() -> String, 16 lowercase hex
#
# Logs one business event per call (omens.auth.email.*). Never the address,
# the code, a token or the identity's id.


const URL_KEY_NATIVE := "guardians"
const URL_KEY_WEB := "guardians-web"
# Attribution label only; the node does not enforce it (as for iris' clients).
const DEVELOPER_KEY := "omens-godot"

var _send: Callable
var _request_id: Callable


func _init(send: Callable, request_id: Callable) -> void:
	_send = send
	_request_id = request_id


# The url key for the surface this build runs on.
static func url_key_for_this_surface() -> String:
	return URL_KEY_WEB if OS.has_feature("web") else URL_KEY_NATIVE


static func route(endpoint: String, auth_path: String, url_key: String) -> String:
	return endpoint + auth_path + "/" + url_key


# Asks the node to e-mail a sign-in code.
# Returns {outcome, status, request_id, expires_in, reason}; outcome is
#   code-sent   a code is on its way; request_id goes with it to verify
#   waitlisted  the address is on the app's waitlist; no code is sent
#   refused     the node said no (status, reason)
#   unreachable no answer (reason = the cause)
func request_code(route_url: String, email: String) -> Dictionary:
	var answer: Dictionary = await _send.call(route_url + "/email/link/request", _headers(), {"email": email})
	var out := _read(answer)
	if out.outcome == "ok":
		var request_id := str(out.result.get("requestId", ""))
		if request_id != "":
			out.outcome = "code-sent"
			out.request_id = request_id
			out.expires_in = int(out.result.get("expiresIn", 0))
		else:
			out.outcome = "waitlisted"
	out.erase("result")
	Log.info(&"omens.auth.email.code", {"outcome": out.outcome, "status": out.status, "reason": out.reason})
	return out


# Trades the code for a session.
# Returns {outcome, status, access_token, refresh_token, expires_at,
# account_status, reason}; outcome is signed-in, refused or unreachable.
func verify_code(route_url: String, request_id: String, code: String) -> Dictionary:
	var headers := _headers()
	headers["X-Request-ID"] = request_id
	headers["x-token-delivery"] = "header"
	var answer: Dictionary = await _send.call(route_url + "/email/link/verify", headers,
		{"code": code.strip_edges(), "requestId": request_id})
	var out := _tokens(_read(answer), answer)
	Log.info(&"omens.auth.email.verify", {"outcome": out.outcome, "status": out.status,
		"account_status": out.account_status, "reason": out.reason})
	return out


# Trades a refresh token for a fresh pair. Same shape as verify_code().
# trigger names why (manual, timer, expiry) for the log.
func refresh(route_url: String, refresh_token: String, trigger: String = "") -> Dictionary:
	var headers := _headers()
	headers["x-token-delivery"] = "header"
	var answer: Dictionary = await _send.call(route_url + "/token/session/refresh", headers, {"refreshToken": refresh_token})
	var out := _tokens(_read(answer), answer)
	Log.info(&"omens.auth.session.refresh", {"trigger": trigger, "outcome": out.outcome, "status": out.status,
		"expires_at": out.expires_at, "reason": out.reason})
	return out


# Revokes both tokens on the node. Idempotent there; returns the outcome
# (signed-out, refused or unreachable).
func logout(logout_url_: String, access_token: String, refresh_token: String) -> String:
	var headers := _headers()
	headers["x-user-identity"] = access_token
	var answer: Dictionary = await _send.call(logout_url_, headers, {"refreshToken": refresh_token})
	var read := _read(answer)
	var outcome: String = "signed-out" if read.outcome == "ok" else read.outcome
	Log.info(&"omens.auth.session.logout", {"outcome": outcome, "status": read.status, "reason": read.reason})
	return outcome


# The node's API base, the root its sign-in route hangs from: <...>/v1/app/auth
# becomes <...>/v1, keeping whatever namespace the node's path carries. "" when
# the auth path is not of that shape.
static func api_base(endpoint: String, auth_path: String) -> String:
	if not auth_path.ends_with("/app/auth"):
		return ""
	return endpoint + auth_path.trim_suffix("/app/auth")


# The node's logout route, beside its sign-in route: <api base>/auth/logout.
static func logout_url(endpoint: String, auth_path: String) -> String:
	var base := api_base(endpoint, auth_path)
	return base + "/auth/logout" if base != "" else ""


# The claims of a JWT, unverified: read for exp only. The token's trust is the
# node's, which proved itself by the handshake.
static func jwt_claims(token: String) -> Dictionary:
	var parts := token.split(".")
	if parts.size() != 3:
		return {}
	var b64 := parts[1].replace("-", "+").replace("_", "/")
	while b64.length() % 4 != 0:
		b64 += "="
	var parsed: Variant = NodeTrust.parse_json(Marshalls.base64_to_raw(b64).get_string_from_utf8())
	return parsed if parsed is Dictionary else {}


# ─── Internals ───────────────────────────────────────────────────────────────


func _headers() -> Dictionary:
	return {"X-Request-ID": str(_request_id.call()), "x-developer-key": DEVELOPER_KEY}


func _read(answer: Dictionary) -> Dictionary:
	return read_answer(answer)


# {outcome: ok|refused|unreachable, status, reason, result}. The node wraps its
# answer as {statusCode, result} and may say no inside a 200 (statusCode >= 400).
# Any reader of the node's API shares it (ClusterRegistryClient).
static func read_answer(answer: Dictionary) -> Dictionary:
	var out := {"outcome": "unreachable", "status": int(answer.get("status", 0)), "reason": "", "result": {}}
	if not answer.get("ok", false):
		out.reason = str(answer.get("cause", "network"))
		return out
	var parsed: Variant = NodeTrust.parse_json(answer.body.get_string_from_utf8())
	var envelope: Dictionary = parsed if parsed is Dictionary else {}
	var code := int(envelope.get("statusCode", out.status))
	if out.status >= 400 or code >= 400:
		out.outcome = "refused"
		out.status = max(out.status, code)
		out.reason = str(envelope.get("error", envelope.get("message", envelope.get("reason", "status-%d" % out.status))))
		return out
	if out.status < 200 or out.status >= 300 or not parsed is Dictionary:
		out.outcome = "refused"
		out.reason = "unexpected-answer"
		return out
	var result: Variant = envelope.get("result", envelope)
	out.outcome = "ok"
	out.result = result if result is Dictionary else {}
	return out


func _tokens(read: Dictionary, answer: Dictionary) -> Dictionary:
	var out := {"outcome": read.outcome, "status": read.status, "reason": read.reason,
		"access_token": "", "refresh_token": "", "expires_at": 0, "account_status": ""}
	if read.outcome != "ok":
		return out
	var result: Dictionary = read.result
	var headers: Dictionary = answer.get("headers", {})
	out.access_token = str(headers.get("x-og-access-token", result.get("accessToken", result.get("access_token", ""))))
	out.refresh_token = str(headers.get("x-og-refresh-token", result.get("refreshToken", result.get("refresh_token", ""))))
	if out.access_token == "":
		out.outcome = "refused"
		out.reason = "no-token"
		return out
	var claims := jwt_claims(out.access_token)
	var exp: Variant = claims.get("exp", 0)
	out.expires_at = int(exp) if (exp is int or exp is float) else 0
	var who: Variant = result.get("user", result.get("identity", result))
	var status: Variant = result.get("accountStatus", (who as Dictionary).get("accountStatus", "") if who is Dictionary else "")
	out.account_status = str(status)
	out.outcome = "signed-in"
	return out
