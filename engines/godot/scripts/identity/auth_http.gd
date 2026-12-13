class_name AuthHttp
extends Node


# Sign-in's one way onto the network: a JSON POST to a node that proved itself.
# The handshake's NodeHttp stays GET-only and credential-free (ADR-015); this
# is the separate road that carries an e-mail address, a code or a token.
#
# Hard Rule 2: the body is UTF-8 bytes with an explicit charset and an explicit
# Content-Length; never chunked. Hard Rule 1: JSON.stringify, no reflection.
# A 10-second timeout, no redirects, Godot's default TLS checks.
#
# post_json() returns {ok, status, body: PackedByteArray, headers: {lowercase
# name: value}, cause}. ok is false only when no HTTP answer arrived.
#
# Web exports ask the browser's fetch, credentials omitted, redirect "error".
# The browser shows a cross-origin answer's headers only where the node lists
# them in Access-Control-Expose-Headers; tokens are read from the body too.


const TIMEOUT_SECONDS: float = 10.0

const _WEB_POST_JS := """
window.__omensAuthPost = function (url, headersJson, body, done) {
	const abort = new AbortController();
	const timer = setTimeout(() => abort.abort(), %d);
	fetch(url, { method: "POST", mode: "cors", credentials: "omit", redirect: "error",
			cache: "no-store", headers: JSON.parse(headersJson), body: body, signal: abort.signal })
		.then((r) => r.text().then((text) => {
			clearTimeout(timer);
			const headers = {};
			r.headers.forEach((value, name) => { headers[name.toLowerCase()] = value; });
			done(true, r.status, text, JSON.stringify(headers), "");
		}))
		.catch((e) => {
			clearTimeout(timer);
			done(false, 0, "", "{}", e && e.name === "AbortError" ? "timeout" : "network-or-redirect");
		});
};
"""

var _web_ready := false


# headers: extra request headers as {name: value}. Content-Type and
# Content-Length are set here and never taken from the caller.
func post_json(url: String, headers: Dictionary, body: Dictionary) -> Dictionary:
	var bytes := JSON.stringify(body).to_utf8_buffer()
	var all := {"Content-Type": "application/json; charset=utf-8", "Accept": "application/json"}
	for name in headers:
		if str(name).to_lower() != "content-type" and str(name).to_lower() != "content-length":
			all[name] = headers[name]
	if OS.has_feature("web"):
		return await _post_web(url, all, bytes)
	var lines := PackedStringArray()
	for name in all:
		lines.append("%s: %s" % [name, all[name]])
	lines.append("Content-Length: %d" % bytes.size())
	var request := HTTPRequest.new()
	request.timeout = TIMEOUT_SECONDS
	request.max_redirects = 0
	add_child(request)
	var err := request.request_raw(url, lines, HTTPClient.METHOD_POST, bytes)
	if err != OK:
		request.queue_free()
		return _failed("request-not-sent")
	var answer: Array = await request.request_completed
	request.queue_free()
	var result: int = answer[0]
	var status: int = answer[1]
	if result == HTTPRequest.RESULT_REDIRECT_LIMIT_REACHED or (result == HTTPRequest.RESULT_SUCCESS and status >= 300 and status < 400):
		return _failed("redirect")
	if result != HTTPRequest.RESULT_SUCCESS:
		return _failed(NodeHttp._cause(result))
	return {"ok": true, "status": status, "body": answer[3], "headers": _header_map(answer[2]), "cause": ""}


func _post_web(url: String, headers: Dictionary, bytes: PackedByteArray) -> Dictionary:
	if not _web_ready:
		JavaScriptBridge.eval(_WEB_POST_JS % int(TIMEOUT_SECONDS * 1000.0), true)
		_web_ready = true
	var pending := _WebAnswer.new()
	# The callback must stay referenced until the browser calls it.
	pending.callback = JavaScriptBridge.create_callback(pending.receive)
	JavaScriptBridge.get_interface("window").__omensAuthPost(url, JSON.stringify(headers), bytes.get_string_from_utf8(), pending.callback)
	var answer: Dictionary = await pending.answered
	return answer


class _WebAnswer:
	extends RefCounted
	signal answered(result: Dictionary)
	var callback: JavaScriptObject

	func receive(args: Array) -> void:
		var ok: bool = args.size() > 0 and bool(args[0])
		if not ok:
			answered.emit(AuthHttp._failed(str(args[4]) if args.size() > 4 else "network"))
			return
		var headers: Variant = JSON.parse_string(str(args[3]))
		answered.emit({"ok": true, "status": int(args[1]), "body": str(args[2]).to_utf8_buffer(),
			"headers": headers if headers is Dictionary else {}, "cause": ""})


static func _header_map(lines: PackedStringArray) -> Dictionary:
	var out := {}
	for line in lines:
		var at := line.find(":")
		if at > 0:
			out[line.substr(0, at).strip_edges().to_lower()] = line.substr(at + 1).strip_edges()
	return out


static func _failed(cause: String) -> Dictionary:
	return {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": cause}
