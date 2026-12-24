class_name ArgosLogClient
extends RefCounted


# Sends one log entry to Argos on the Cluster this session uses (I-0439, the
# log contract; I-0446 item 1):
#
#   POST {cluster}/v1/argos/api/log
#       x-user-identity: the sign-in token, no Bearer prefix
#       {ts, level, god: "omens", msg, requestId?, meta?}
#
# The Cluster's front door sets userId, cluster and node from the verified
# token and its own binding, so omens sends none of them. msg is the event's
# category; meta is its props, already redacted by Log. Neither ever holds a
# token, a key, a secret or words the person typed.
#
# The sign-in token goes only to a Cluster endpoint on https, port 443
# (ClusterRules.secure_endpoint). This client logs nothing itself: it serves
# the log, and the log does not narrate its own transport (CLAUDE.md, "The log
# is for the system"). Callers keep the counts.
#
# Hard Rule 3: a token provider asked on each call. Network and request id are
# injected, so every path runs without a Cluster:
#   post           : func(url, headers: Dictionary, body: Dictionary) -> {ok, status, body, headers, cause}
#   token_provider : func() -> String, "" when there is no session
#   request_id     : func() -> String


const PATH := "/v1/argos/api/log"
const GOD := "omens"
const LEVELS: Array[String] = ["ERROR", "WARN", "INFO", "DEBUG", "TRACE"]
const DEVELOPER_KEY := "omens-godot"

var _post: Callable
var _token: Callable
var _request_id: Callable


func _init(post: Callable, token_provider: Callable, request_id: Callable) -> void:
	_post = post
	_token = token_provider
	_request_id = request_id


static func url(cluster_endpoint: String) -> String:
	var base := cluster_endpoint.strip_edges()
	while base.ends_with("/"):
		base = base.left(-1)
	return base + PATH


# One entry by the contract. level is one of LEVELS (anything else is INFO);
# ts is ISO 8601 UTC. Values in meta are kept as JSON can carry them.
static func entry(level: String, category: String, props: Dictionary, ts: String) -> Dictionary:
	var out := {"ts": ts, "level": level if LEVELS.has(level) else "INFO", "god": GOD, "msg": category}
	if not props.is_empty():
		out["meta"] = props.duplicate(true)
	return out


# Now, as the contract's ts: 2026-12-24T05:03:50Z.
static func now_iso() -> String:
	return Time.get_datetime_string_from_system(true) + "Z"


# Returns {outcome, status, reason}; outcome is
#   sent        the Cluster took it (2xx)
#   no-cluster  no Cluster endpoint on https:443; nothing was sent
#   signed-out  no token; nothing was sent
#   refused     the Cluster said no (status, reason)
#   unreachable no answer (reason = the cause)
func send(cluster_endpoint: String, one: Dictionary) -> Dictionary:
	var out := {"outcome": "no-cluster", "status": 0, "reason": ""}
	if not ClusterRules.secure_endpoint(cluster_endpoint):
		out.reason = "no Cluster endpoint on https:443: choose a Cluster first"
		return out
	var token: String = await _token.call()
	if token == "":
		out.outcome = "signed-out"
		out.reason = "no session: sign in first"
		return out
	var headers := {"X-Request-ID": str(_request_id.call()), "x-developer-key": DEVELOPER_KEY,
		"x-user-identity": token}
	var read := EmailSignIn.read_answer(await _post.call(url(cluster_endpoint), headers, one))
	out.outcome = "sent" if read.outcome == "ok" else read.outcome
	out.status = read.status
	out.reason = read.reason
	return out
