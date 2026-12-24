class_name PoseidonClient
extends RefCounted


# Poseidon, the MCP relay, on the Cluster this session uses (I-0457;
# poseidon's call description, report 2026-12-24 05:22):
#
#   GET  {cluster}/v1/poseidon/mcp/servers
#   POST {cluster}/v1/poseidon/mcp/<codename>
#        accept: application/json, text/event-stream   (both, or 406)
#        {"jsonrpc": "2.0", "id": n, "method": "tools/list" | "tools/call", "params": {...}}
#   x-user-identity: the sign-in token on both (Ares verifies it).
#
# Answers are plain JSON. No initialize call and no session id are needed.
# A tool's own error is a 200 with result.isError true.
#
# A tool's arguments and results can hold the person's words or data: they go
# to Poseidon and back to the caller only, never to the log. Logs
# omens.poseidon.servers (outcome, status, count) and omens.poseidon.rpc
# (outcome, status, codename, method, is_error).


const PREFIX := "/v1/poseidon/mcp"
const ACCEPT := "application/json, text/event-stream"

var _get_json: Callable
var _post: Callable
var _token: Callable
var _request_id: Callable
var _next_id := 1


# get: func(url, headers) and post: func(url, headers, body), as AuthHttp's.
func _init(get_json: Callable, post_json: Callable, token_provider: Callable, request_id: Callable) -> void:
	_get_json = get_json
	_post = post_json
	_token = token_provider
	_request_id = request_id


static func base(cluster_endpoint: String) -> String:
	var b := cluster_endpoint.strip_edges()
	while b.ends_with("/"):
		b = b.left(-1)
	return b + PREFIX


# A codename is a path segment: lower-case letters, digits, "-" and "_".
static func valid_codename(codename: String) -> bool:
	return RegEx.create_from_string("^[a-z0-9_-]{1,64}$").search(codename) != null


# Returns {outcome, status, reason, servers: [{codename, description, auth}]};
# outcome is ok | no-cluster | signed-out | refused | unreachable.
func list_servers(cluster_endpoint: String) -> Dictionary:
	var out := {"outcome": "no-cluster", "status": 0, "reason": "", "servers": []}
	var headers := await _headers(cluster_endpoint, out)
	if headers.is_empty():
		return _logged_servers(out)
	var read := EmailSignIn.read_answer(await _get_json.call(base(cluster_endpoint) + "/servers", headers))
	out.outcome = read.outcome
	out.status = read.status
	out.reason = read.reason
	if read.outcome == "ok":
		var servers: Array = []
		var rows: Variant = read.result.get("servers", [])
		for row in (rows if rows is Array else []):
			if row is Dictionary and valid_codename(str(row.get("codename", ""))):
				var auth: Variant = row.get("auth", {})
				servers.append({"codename": str(row.codename), "description": str(row.get("description", "")),
					"auth": str(auth.get("type", "")) if auth is Dictionary else ""})
		out.servers = servers
	return _logged_servers(out)


# One JSON-RPC call. Returns {outcome, status, reason, result, is_error};
# outcome is ok | bad-codename | no-cluster | signed-out | refused | unreachable.
func rpc(cluster_endpoint: String, codename: String, method: String, params: Dictionary = {}) -> Dictionary:
	var out := {"outcome": "bad-codename", "status": 0, "reason": "", "result": {}, "is_error": false,
		"codename": codename, "method": method}
	if not valid_codename(codename):
		out.reason = "not a server codename"
		return _logged_rpc(out)
	out.outcome = "no-cluster"
	var headers := await _headers(cluster_endpoint, out)
	if headers.is_empty():
		return _logged_rpc(out)
	headers["Accept"] = ACCEPT
	var call := {"jsonrpc": "2.0", "id": _next_id, "method": method, "params": params}
	_next_id += 1
	var answer: Dictionary = await _post.call(base(cluster_endpoint) + "/" + codename, headers, call)
	var read := EmailSignIn.read_answer(answer)
	out.status = read.status
	if read.outcome != "ok":
		out.outcome = read.outcome
		out.reason = read.reason
		var parsed: Variant = JSON.parse_string(answer.get("body", PackedByteArray()).get_string_from_utf8()) if answer.get("ok", false) else null
		if parsed is Dictionary and parsed.get("error") is Dictionary:
			out.reason = str(parsed.error.get("message", out.reason))
		return _logged_rpc(out)
	var whole: Variant = JSON.parse_string(answer.body.get_string_from_utf8())
	if whole is Dictionary and whole.get("error") is Dictionary:
		out.outcome = "refused"
		out.reason = str(whole.error.get("message", "json-rpc error"))
		return _logged_rpc(out)
	var result: Variant = whole.get("result", {}) if whole is Dictionary else {}
	out.outcome = "ok"
	out.result = result if result is Dictionary else {}
	out.is_error = bool(out.result.get("isError", false))
	return _logged_rpc(out)


# The text parts of a tools/call result, joined.
static func text_of(result: Dictionary) -> String:
	var parts := PackedStringArray()
	var content: Variant = result.get("content", [])
	for item in (content if content is Array else []):
		if item is Dictionary and str(item.get("type", "")) == "text":
			parts.append(str(item.get("text", "")))
	return "\n".join(parts)


func _headers(cluster_endpoint: String, out: Dictionary) -> Dictionary:
	if not ClusterRules.secure_endpoint(cluster_endpoint):
		out.reason = "no Cluster endpoint on https:443: choose a Cluster first"
		return {}
	var token: String = await _token.call()
	if token == "":
		out.outcome = "signed-out"
		out.reason = "no session: sign in first"
		return {}
	return {"x-user-identity": token, "x-request-id": str(_request_id.call())}


static func _logged_servers(out: Dictionary) -> Dictionary:
	var props := {"outcome": out.outcome, "status": out.status, "count": out.servers.size()}
	if out.outcome == "ok":
		Log.info(&"omens.poseidon.servers", props)
	else:
		Log.warn(&"omens.poseidon.servers", props)
	return out


static func _logged_rpc(out: Dictionary) -> Dictionary:
	var props := {"outcome": out.outcome, "status": out.status, "codename": out.codename if valid_codename(out.codename) else "?",
		"method": out.method, "is_error": out.is_error}
	if out.outcome == "ok" and not out.is_error:
		Log.info(&"omens.poseidon.rpc", props)
	else:
		Log.warn(&"omens.poseidon.rpc", props)
	return out
