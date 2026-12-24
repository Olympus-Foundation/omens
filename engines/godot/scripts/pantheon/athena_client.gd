class_name AthenaClient
extends RefCounted


# Athena, the chat, on the Cluster this session uses (I-0457; athena's call
# description, report 2026-12-24 05:40, read at athena #7):
#
#   POST {cluster}/v1/athena/chat
#       x-user-identity: the sign-in token (the only token; no Bearer)
#       x-request-id: ties the turn to Athena's lines
#       {prompt, agentId?, conversationId?, saveConversation: false}
#   → 200 text/event-stream, frames in order:
#       event: metadata    {requestId, conversationId?}
#       event: message     {type: "token", content} one per token
#       event: warning     {reason: "max_tokens_reached", message}
#       event: provenance  {chatProvider, chatModel, tokensIn, tokensOut, ...}
#       event: message     data: [DONE]
#     an error is event: message {type: "error", code, content}
#     ":keepalive" comments every 15 s are ignored
#   → 4xx/5xx JSON; Ares answers 401 and 503 first.
#
# The stream closes when the turn ends, so the whole body is read and then
# parsed. The prompt and the reply are the person's and the brain's words:
# neither is ever logged. omens.athena.chat logs the outcome, the status, the
# reply's length, the provider, the model and the token counts.


const PATH := "/v1/athena/chat"
const TIMEOUT_SECONDS := 120.0
const DONE := "[DONE]"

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


# A brain name as athena lists them (athena, thoth, openai, claude, ...).
static func valid_agent_id(agent_id: String) -> bool:
	var re := RegEx.create_from_string("^[a-z0-9_-]{1,32}$")
	return re.search(agent_id) != null


# Athena continues a conversation under a UUID its own metadata frame gave, or
# a thread's lens id: 18 characters, or 15 (athena 061911, I-0491.2). Anything
# else is left out, and Athena starts a new conversation.
static func valid_conversation_id(conversation_id: String) -> bool:
	var uuid := RegEx.create_from_string("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$")
	var lens := RegEx.create_from_string("^[A-Za-z0-9]{15}([A-Za-z0-9]{3})?$")
	return uuid.search(conversation_id) != null or lens.search(conversation_id) != null


# Returns {outcome, status, reason, text, conversation_id, request_id, agent_name,
# provider, model, tokens_in, tokens_out, warning, done}; outcome is
# answered | empty | no-cluster | signed-out | refused | failed | unreachable.
func chat(cluster_endpoint: String, prompt: String, agent_id: String = "", conversation_id: String = "") -> Dictionary:
	var out := {"outcome": "no-cluster", "status": 0, "reason": "", "text": "", "conversation_id": "",
		"request_id": "", "agent_name": "", "provider": "", "model": "", "tokens_in": 0, "tokens_out": 0,
		"warning": "", "done": false}
	if prompt.strip_edges() == "":
		out.outcome = "empty"
		out.reason = "nothing to ask"
		return _logged(out)
	if not ClusterRules.secure_endpoint(cluster_endpoint):
		out.reason = "no Cluster endpoint on https:443: choose a Cluster first"
		return _logged(out)
	var token: String = await _token.call()
	if token == "":
		out.outcome = "signed-out"
		out.reason = "no session: sign in first"
		return _logged(out)
	var headers := {"x-user-identity": token, "x-request-id": str(_request_id.call()),
		"Accept": "text/event-stream, application/json"}
	var body := {"prompt": prompt, "saveConversation": false}
	if valid_agent_id(agent_id):
		body["agentId"] = agent_id
	if valid_conversation_id(conversation_id):
		body["conversationId"] = conversation_id
	var answer: Dictionary = await _post.call(url(cluster_endpoint), headers, body, TIMEOUT_SECONDS)
	out.status = int(answer.get("status", 0))
	if not answer.get("ok", false):
		out.outcome = "unreachable"
		out.reason = str(answer.get("cause", "network"))
		return _logged(out)
	var got: Dictionary = answer.get("headers", {})
	var text: String = answer.body.get_string_from_utf8()
	if not str(got.get("content-type", "")).begins_with("text/event-stream"):
		out.outcome = "refused"
		out.reason = _reason(text, out.status)
		return _logged(out)
	out.agent_name = str(got.get("x-agent-name", ""))
	out.provider = str(got.get("x-agent-provider", ""))
	_read_stream(text, out)
	if out.outcome == "failed":
		return _logged(out)
	if out.status < 200 or out.status >= 300:
		out.outcome = "refused"
		if out.reason == "":
			out.reason = "status-%d" % out.status
		return _logged(out)
	out.outcome = "answered"
	return _logged(out)


# Folds the frames of one finished stream into out. An error frame makes the
# outcome failed, with its code as the reason.
static func _read_stream(stream: String, out: Dictionary) -> void:
	for frame in frames(stream):
		var data: String = frame.data
		if data == DONE:
			out.done = true
			continue
		var parsed: Variant = JSON.parse_string(data)
		if not parsed is Dictionary:
			continue
		match frame.event:
			"metadata":
				out.request_id = str(parsed.get("requestId", ""))
				out.conversation_id = str(parsed.get("conversationId", ""))
			"warning":
				out.warning = str(parsed.get("reason", "warning"))
			"provenance":
				out.provider = str(parsed.get("chatProvider", out.provider))
				out.model = str(parsed.get("chatModel", ""))
				out.tokens_in = int(parsed.get("tokensIn", 0))
				out.tokens_out = int(parsed.get("tokensOut", 0))
			_:
				match str(parsed.get("type", "")):
					"token":
						out.text += str(parsed.get("content", ""))
					"error":
						out.outcome = "failed"
						out.reason = str(parsed.get("code", "error"))


# The frames of a text/event-stream body: [{event, data}], comments dropped,
# several data lines joined by "\n", event "message" when none is named.
static func frames(stream: String) -> Array[Dictionary]:
	var all: Array[Dictionary] = []
	var normal := stream.replace("\r\n", "\n").replace("\r", "\n")
	for block in normal.split("\n\n", false):
		var event := "message"
		var data := PackedStringArray()
		for line in block.split("\n", false):
			if line.begins_with(":"):
				continue
			var colon := line.find(":")
			var field := line if colon < 0 else line.left(colon)
			var value := "" if colon < 0 else line.substr(colon + 1)
			if value.begins_with(" "):
				value = value.substr(1)
			if field == "event":
				event = value
			elif field == "data":
				data.append(value)
		if not data.is_empty():
			all.append({"event": event, "data": "\n".join(data)})
	return all


static func _reason(text: String, status: int) -> String:
	var parsed: Variant = JSON.parse_string(text)
	if parsed is Dictionary:
		for key in ["code", "error"]:
			if str(parsed.get(key, "")) != "":
				return str(parsed[key])
	return "status-%d" % status


static func _logged(out: Dictionary) -> Dictionary:
	var props := {"outcome": out.outcome, "status": out.status, "chars": out.text.length(),
		"provider": out.provider, "model": out.model, "tokens_in": out.tokens_in,
		"tokens_out": out.tokens_out, "warning": out.warning, "done": out.done}
	if out.outcome == "answered":
		Log.info(&"omens.athena.chat", props)
	else:
		Log.warn(&"omens.athena.chat", props)
	return out
