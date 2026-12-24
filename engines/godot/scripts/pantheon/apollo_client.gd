class_name ApolloClient
extends RefCounted


# Apollo, the voice, on the Cluster this session uses (I-0457; apollo's call
# description, report 2026-12-24 05:19):
#
#   POST {cluster}/v1/apollo/speak
#       x-user-identity: the sign-in token (Ares verifies it)
#       x-request-id: ties Apollo's ledger rows to this call
#       {text, format: "mp3" | "wav"}
#   → 200 the audio bytes; Content-Type audio/mpeg or audio/wav (trust it)
#     x-apollo-provider, x-apollo-model, x-apollo-voice, x-apollo-turn-id
#   → 4xx/5xx JSON {error} or {type: "error", code, ...}; Ares answers 401
#     (no or bad sign-in token) and 503 (Cluster not operational) first.
#
# The text is the person's words: it goes to Apollo only, never to the log.
# Logs omens.apollo.speak: outcome, status, bytes, content type, provider.


const PATH := "/v1/apollo/speak"
const FORMATS: Array[String] = ["mp3", "wav"]
const TIMEOUT_SECONDS := 30.0

var _post: Callable
var _token: Callable
var _request_id: Callable


# post: func(url, headers, body, timeout_seconds) -> {ok, status, body, headers, cause}
func _init(post: Callable, token_provider: Callable, request_id: Callable) -> void:
	_post = post
	_token = token_provider
	_request_id = request_id


static func url(cluster_endpoint: String) -> String:
	var base := cluster_endpoint.strip_edges()
	while base.ends_with("/"):
		base = base.left(-1)
	return base + PATH


# Returns {outcome, status, reason, audio, content_type, provider, model, voice, turn_id};
# outcome is spoken | empty | no-cluster | signed-out | refused | unreachable.
func speak(cluster_endpoint: String, text: String, format: String = "mp3") -> Dictionary:
	var out := {"outcome": "no-cluster", "status": 0, "reason": "", "audio": PackedByteArray(),
		"content_type": "", "provider": "", "model": "", "voice": "", "turn_id": ""}
	if text.strip_edges() == "":
		out.outcome = "empty"
		out.reason = "nothing to say"
		return _logged(out)
	if not ClusterRules.secure_endpoint(cluster_endpoint):
		out.reason = "no Cluster endpoint on https:443: choose a Cluster first"
		return _logged(out)
	var token: String = await _token.call()
	if token == "":
		out.outcome = "signed-out"
		out.reason = "no session: sign in first"
		return _logged(out)
	var headers := {"x-user-identity": token, "x-request-id": str(_request_id.call()), "Accept": "audio/*, application/json"}
	var body := {"text": text, "format": format if FORMATS.has(format) else "mp3"}
	var answer: Dictionary = await _post.call(url(cluster_endpoint), headers, body, TIMEOUT_SECONDS)
	out.status = int(answer.get("status", 0))
	if not answer.get("ok", false):
		out.outcome = "unreachable"
		out.reason = str(answer.get("cause", "network"))
		return _logged(out)
	var got: Dictionary = answer.get("headers", {})
	out.content_type = str(got.get("content-type", ""))
	if out.status < 200 or out.status >= 300 or not out.content_type.begins_with("audio/"):
		out.outcome = "refused"
		out.reason = _reason(answer.body, out.status)
		return _logged(out)
	out.outcome = "spoken"
	out.audio = answer.body
	out.provider = str(got.get("x-apollo-provider", ""))
	out.model = str(got.get("x-apollo-model", ""))
	out.voice = str(got.get("x-apollo-voice", ""))
	out.turn_id = str(got.get("x-apollo-turn-id", ""))
	return _logged(out)


static func _reason(body: PackedByteArray, status: int) -> String:
	var parsed: Variant = JSON.parse_string(body.get_string_from_utf8())
	if parsed is Dictionary:
		for key in ["code", "error"]:
			if str(parsed.get(key, "")) != "":
				return str(parsed[key])
	return "status-%d" % status


static func _logged(out: Dictionary) -> Dictionary:
	var props := {"outcome": out.outcome, "status": out.status, "bytes": out.audio.size(),
		"content_type": out.content_type, "provider": out.provider}
	if out.outcome == "spoken":
		Log.info(&"omens.apollo.speak", props)
	else:
		Log.warn(&"omens.apollo.speak", props)
	return out
