class_name DelphiFeedbackClient
extends RefCounted


# Feedback to Delphi, with this run's session log (I-0446 item 2), on the node
# this session signed in to:
#
#   POST <api base>/app/delphi/<app key>/submit
#       x-user-identity: the sign-in token, no Bearer prefix
#       {body, severity?, source, clientVersion, deviceModel, submittedAt,
#        sessionLog?: {fileName, contentBase64}}
#   → {statusCode, result: {neuronId, ...}}
#
# The same route iris' clients use (grid ApiRouteDelphi). The node keeps the
# session log as a file on the thread, up to MAX_LOG_BYTES.
#
# The session log is Log.export_text(): already redacted at the source (Log
# never holds a token, and keeps only an e-mail's domain). scrub() runs again
# on the text before it leaves, as a second guard against any token, key or
# Bearer value. The feedback text is the person's own words: it goes in the
# body to Delphi and nowhere else, never into the log.
#
# Logs omens.delphi.feedback: outcome, status, whether a log rode along and
# its size. Never the text, the log or the node's refusal text.


const APP_KEY := "olympus-omens"
const SOURCE := "Feedback"
const SEVERITIES: Array[String] = ["Low", "Medium", "High", "Critical"]
const MAX_LOG_BYTES := 4 * 1024 * 1024
const DEVELOPER_KEY := "omens-godot"

var _post: Callable
var _token: Callable
var _request_id: Callable


func _init(post: Callable, token_provider: Callable, request_id: Callable) -> void:
	_post = post
	_token = token_provider
	_request_id = request_id


static func url(api_base: String, app_key: String = APP_KEY) -> String:
	return "%s/app/delphi/%s/submit" % [api_base, app_key]


# Masks what must never leave in a log: JWTs, Bearer values, PEM blocks.
static func scrub(text: String) -> String:
	var out := text
	var pem := RegEx.create_from_string("-----BEGIN [A-Z0-9 ]+-----[\\s\\S]*?-----END [A-Z0-9 ]+-----")
	out = pem.sub(out, "***", true)
	var jwt := RegEx.create_from_string("eyJ[A-Za-z0-9_-]+\\.[A-Za-z0-9_-]+\\.[A-Za-z0-9_-]+")
	out = jwt.sub(out, "***", true)
	var bearer := RegEx.create_from_string("(?i)bearer\\s+[A-Za-z0-9._~+/=-]+")
	out = bearer.sub(out, "Bearer ***", true)
	return out


# The request body. session_log "" sends no log.
static func body(text: String, severity: String, session_log: String, client_version: String,
		device_model: String, submitted_at: String) -> Dictionary:
	var out := {"body": text, "source": SOURCE, "clientVersion": client_version,
		"deviceModel": device_model, "submittedAt": submitted_at}
	if SEVERITIES.has(severity):
		out["severity"] = severity
	if session_log != "":
		var bytes := scrub(session_log).to_utf8_buffer()
		out["sessionLog"] = {"fileName": "omens-session-%s.log" % submitted_at.replace(":", "").replace("-", ""),
			"contentBase64": Marshalls.raw_to_base64(bytes)}
	return out


# Returns {outcome, status, reason, thread_id, log_bytes}; outcome is
#   submitted   Delphi took it
#   empty       no text and no log; nothing was sent
#   too-large   the log is over MAX_LOG_BYTES; nothing was sent
#   signed-out  no node or no token; nothing was sent
#   refused     the node said no (status; reason not logged)
#   unreachable no answer
func submit(api_base: String, text: String, severity: String, session_log: String,
		client_version: String, device_model: String) -> Dictionary:
	var out := {"outcome": "signed-out", "status": 0, "reason": "", "thread_id": "", "log_bytes": 0}
	if text.strip_edges() == "" and session_log == "":
		out.outcome = "empty"
		out.reason = "write some feedback or include the session log"
		return _logged(out)
	if api_base == "":
		out.reason = "no node: sign in first"
		return _logged(out)
	var token: String = await _token.call()
	if token == "":
		out.reason = "no session: sign in first"
		return _logged(out)
	var payload := body(text, severity, session_log, client_version, device_model, ArgosLogClient.now_iso())
	if payload.has("sessionLog"):
		out.log_bytes = Marshalls.base64_to_raw(str(payload.sessionLog.contentBase64)).size()
		if out.log_bytes > MAX_LOG_BYTES:
			out.outcome = "too-large"
			out.reason = "the session log is over %d bytes" % MAX_LOG_BYTES
			return _logged(out)
	var headers := {"X-Request-ID": str(_request_id.call()), "x-developer-key": DEVELOPER_KEY,
		"x-user-identity": token}
	var read := EmailSignIn.read_answer(await _post.call(url(api_base), headers, payload))
	out.outcome = "submitted" if read.outcome == "ok" else read.outcome
	out.status = read.status
	out.reason = read.reason
	if read.outcome == "ok":
		out.thread_id = str(read.result.get("neuronId", ""))
	return _logged(out)


static func _logged(out: Dictionary) -> Dictionary:
	var props := {"outcome": out.outcome, "status": out.status, "with_log": out.log_bytes > 0, "log_bytes": out.log_bytes}
	if out.outcome == "submitted":
		Log.info(&"omens.delphi.feedback", props)
	else:
		Log.warn(&"omens.delphi.feedback", props)
	return out
