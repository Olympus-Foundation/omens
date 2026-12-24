class_name AuthHttp
extends Node


# The road onto the network that carries an e-mail address, a code or a token,
# to a node that proved itself: a JSON POST for sign-in, and a GET for a
# signed-in read (the cluster list). The handshake's NodeHttp stays GET-only
# and credential-free (ADR-015); nothing that carries a credential goes there.
#
# Hard Rule 2: a body is UTF-8 bytes with an explicit charset and an explicit
# Content-Length; never chunked. A GET sends no body. Hard Rule 1:
# JSON.stringify, no reflection. A 10-second timeout, no redirects, Godot's
# default TLS checks.
#
# post_json() and get_json() return {ok, status, body: PackedByteArray,
# headers: {lowercase name: value}, cause}. ok is false only when no HTTP
# answer arrived.
#
# Web exports ask the browser's fetch, credentials omitted, redirect "error".
# The browser shows a cross-origin answer's headers only where the node lists
# them in Access-Control-Expose-Headers; tokens are read from the body too.


const TIMEOUT_SECONDS: float = 10.0

const _WEB_JS := """
window.__omensAuthFetch = function (method, url, headersJson, body, done, timeoutMs, binary) {
	const abort = new AbortController();
	const timer = setTimeout(() => abort.abort(), timeoutMs || %d);
	const init = { method: method, mode: "cors", credentials: "omit", redirect: "error",
			cache: "no-store", headers: JSON.parse(headersJson), signal: abort.signal };
	if (method !== "GET") init.body = body;
	const read = (r) => binary
		? r.arrayBuffer().then((buf) => {
			const bytes = new Uint8Array(buf);
			let s = "";
			for (let i = 0; i < bytes.length; i += 0x8000) s += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
			return btoa(s);
		})
		: r.text();
	fetch(url, init)
		.then((r) => read(r).then((text) => {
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
# Content-Length are set here and never taken from the caller. body is a
# Dictionary, or an Array (a batch of Argos entries).
func post_json(url: String, headers: Dictionary, body: Variant) -> Dictionary:
	var bytes := JSON.stringify(body).to_utf8_buffer()
	var all := {"Content-Type": "application/json; charset=utf-8", "Accept": "application/json"}
	for name in headers:
		if str(name).to_lower() != "content-type" and str(name).to_lower() != "content-length":
			all[name] = headers[name]
	if OS.has_feature("web"):
		return await _web("POST", url, all, bytes.get_string_from_utf8())
	var lines := _lines(all)
	lines.append("Content-Length: %d" % bytes.size())
	return await _native(url, lines, HTTPClient.METHOD_POST, bytes)


# A POST whose answer may be binary (audio): the body comes back as the exact
# bytes, on the web too (read as an ArrayBuffer, passed over as base64), with
# its own timeout for answers that take longer than a sign-in.
func post_binary(url: String, headers: Dictionary, body: Dictionary, timeout_seconds: float = 30.0) -> Dictionary:
	var bytes := JSON.stringify(body).to_utf8_buffer()
	var all := {"Content-Type": "application/json; charset=utf-8"}
	for name in headers:
		if str(name).to_lower() != "content-type" and str(name).to_lower() != "content-length":
			all[name] = headers[name]
	if OS.has_feature("web"):
		return await _web("POST", url, all, bytes.get_string_from_utf8(), timeout_seconds, true)
	var lines := _lines(all)
	lines.append("Content-Length: %d" % bytes.size())
	return await _native(url, lines, HTTPClient.METHOD_POST, bytes, timeout_seconds)


# A signed-in read: GET with the caller's headers (the token among them) and no
# body. Content-Type and Content-Length are never taken from the caller.
func get_json(url: String, headers: Dictionary) -> Dictionary:
	var all := {"Accept": "application/json"}
	for name in headers:
		if str(name).to_lower() != "content-type" and str(name).to_lower() != "content-length":
			all[name] = headers[name]
	if OS.has_feature("web"):
		return await _web("GET", url, all, "")
	return await _native(url, _lines(all), HTTPClient.METHOD_GET, PackedByteArray())


func _lines(headers: Dictionary) -> PackedStringArray:
	var lines := PackedStringArray()
	for name in headers:
		lines.append("%s: %s" % [name, headers[name]])
	return lines


func _native(url: String, lines: PackedStringArray, method: HTTPClient.Method, bytes: PackedByteArray,
		timeout_seconds: float = TIMEOUT_SECONDS) -> Dictionary:
	var request := HTTPRequest.new()
	request.timeout = timeout_seconds
	request.max_redirects = 0
	add_child(request)
	var err := request.request_raw(url, lines, method, bytes)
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


func _web(method: String, url: String, headers: Dictionary, body: String,
		timeout_seconds: float = TIMEOUT_SECONDS, binary: bool = false) -> Dictionary:
	if not _web_ready:
		JavaScriptBridge.eval(_WEB_JS % int(TIMEOUT_SECONDS * 1000.0), true)
		_web_ready = true
	var pending := _WebAnswer.new()
	pending.binary = binary
	# The callback must stay referenced until the browser calls it.
	pending.callback = JavaScriptBridge.create_callback(pending.receive)
	JavaScriptBridge.get_interface("window").__omensAuthFetch(method, url, JSON.stringify(headers), body, pending.callback,
		int(timeout_seconds * 1000.0), binary)
	var answer: Dictionary = await pending.answered
	return answer


class _WebAnswer:
	extends RefCounted
	signal answered(result: Dictionary)
	var callback: JavaScriptObject
	var binary := false

	func receive(args: Array) -> void:
		var ok: bool = args.size() > 0 and bool(args[0])
		if not ok:
			answered.emit(AuthHttp._failed(str(args[4]) if args.size() > 4 else "network"))
			return
		var headers: Variant = JSON.parse_string(str(args[3]))
		var body: PackedByteArray = Marshalls.base64_to_raw(str(args[2])) if binary else str(args[2]).to_utf8_buffer()
		answered.emit({"ok": true, "status": int(args[1]), "body": body,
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
