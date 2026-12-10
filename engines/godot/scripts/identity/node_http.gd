class_name NodeHttp
extends Node


# The handshake's one way onto the network (ADR-015): a GET with no
# credentials and no custom headers, a 5-second timeout, and no redirects.
# TLS and certificate checks are Godot's defaults and are never relaxed.
#
# fetch() returns {ok: bool, status: int, body: PackedByteArray, cause: String}.
# ok is false only when no HTTP answer arrived; a 404 is ok with status 404.
# A redirect is refused: it comes back as ok = false, cause "redirect".
#
# Web exports: HTTPRequest rides the browser's fetch, which follows redirects
# before Godot sees them. So on the web this asks the browser directly, with
# redirect: "error", credentials omitted, no custom headers and the same
# timeout. The browser hides why a cross-origin fetch failed (a redirect, CORS
# and TLS look alike), so the cause there is "network-or-redirect".


const TIMEOUT_SECONDS: float = 5.0

const _WEB_FETCH_JS := """
window.__omensNodeFetch = function (url, done) {
	const abort = new AbortController();
	const timer = setTimeout(() => abort.abort(), %d);
	fetch(url, { method: "GET", mode: "cors", credentials: "omit", redirect: "error",
			cache: "no-store", signal: abort.signal })
		.then((r) => r.arrayBuffer().then((buf) => {
			clearTimeout(timer);
			const bytes = new Uint8Array(buf);
			let bin = "";
			for (let i = 0; i < bytes.length; i += 0x8000) {
				bin += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
			}
			done(true, r.status, btoa(bin), "");
		}))
		.catch((e) => {
			clearTimeout(timer);
			done(false, 0, "", e && e.name === "AbortError" ? "timeout" : "network-or-redirect");
		});
};
"""

var _web_ready := false


func fetch(url: String) -> Dictionary:
	if OS.has_feature("web"):
		return await _fetch_web(url)
	var request := HTTPRequest.new()
	request.timeout = TIMEOUT_SECONDS
	request.max_redirects = 0
	add_child(request)
	var err := request.request(url)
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
		return _failed(_cause(result))
	return {"ok": true, "status": status, "body": answer[3], "cause": ""}


func _fetch_web(url: String) -> Dictionary:
	if not _web_ready:
		JavaScriptBridge.eval(_WEB_FETCH_JS % int(TIMEOUT_SECONDS * 1000.0), true)
		_web_ready = true
	var pending := _WebAnswer.new()
	# The callback must stay referenced until the browser calls it.
	pending.callback = JavaScriptBridge.create_callback(pending.receive)
	JavaScriptBridge.get_interface("window").__omensNodeFetch(url, pending.callback)
	var answer: Dictionary = await pending.answered
	return answer


class _WebAnswer:
	extends RefCounted
	signal answered(result: Dictionary)
	var callback: JavaScriptObject

	func receive(args: Array) -> void:
		var ok: bool = args.size() > 0 and bool(args[0])
		if not ok:
			answered.emit(NodeHttp._failed(str(args[3]) if args.size() > 3 else "network"))
			return
		answered.emit({"ok": true, "status": int(args[1]), "body": Marshalls.base64_to_raw(str(args[2])), "cause": ""})


static func _cause(result: int) -> String:
	match result:
		HTTPRequest.RESULT_TLS_HANDSHAKE_ERROR: return "tls"
		HTTPRequest.RESULT_CANT_RESOLVE: return "dns"
		HTTPRequest.RESULT_CANT_CONNECT: return "connect"
		HTTPRequest.RESULT_TIMEOUT: return "timeout"
		HTTPRequest.RESULT_BODY_SIZE_LIMIT_EXCEEDED: return "body-too-large"
	return "network"


static func _failed(cause: String) -> Dictionary:
	return {"ok": false, "status": 0, "body": PackedByteArray(), "cause": cause}
