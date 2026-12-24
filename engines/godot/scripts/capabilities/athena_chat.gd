class_name AthenaChatCapability
extends Capability


# "Athena: Chat" (I-0457): one chat turn with Athena on the Cluster this
# session uses, with the sign-in token. AthenaClient logs omens.athena.chat;
# this capability adds no event, and the prompt and the reply are shown in the
# result only, never logged.
#
# PASS     Athena answered and the stream ended with [DONE]
# PARTIAL  Athena answered but stopped at its cap, or the stream ended early
# FAIL     not signed in, no Cluster that counts, an error frame, or Athena
#          refused or could not be reached (Ares' 401/503 included)

const SHOWN_CHARS := 2000

# The conversation Athena's last metadata frame named, for the next turn.
static var _last_conversation := ""


func id() -> StringName:
	return &"pantheon.athena.chat"


func display_name() -> String:
	return "Athena: Chat"


func category() -> StringName:
	return &"pantheon"


func description() -> String:
	return "One chat turn with Athena on the chosen Cluster (POST /v1/athena/chat, the sign-in token); the reply is shown, never logged."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"grid.cluster.select"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{"name": &"prompt", "type": TYPE_STRING, "default": "Say hello to Omens in one sentence.", "required": true,
			"hint": "Sent to Athena only; never written to the log."},
		{"name": &"agent", "type": TYPE_STRING, "default": "", "required": false,
			"hint": "Optional brain (athena, thoth, openai, claude, ...); empty means the Cluster's default"},
		{"name": &"continue_conversation", "type": TYPE_BOOL, "default": false, "required": false,
			"hint": "Continue the conversation Athena named on the last turn"},
	]


func run_async(params: Dictionary, context) -> void:
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first"))
		return
	var endpoint := Clusters.call_endpoint()
	if endpoint == "":
		context.done(CapabilityResult.fail("no Cluster that counts: run Cluster first"))
		return
	var client := AthenaClient.new(AuthSession.network().post_binary, AuthSession.token_provider(),
		AuthSession.request_id_provider())
	var conversation := _last_conversation if bool(params.get(&"continue_conversation", false)) else ""
	var r: Dictionary = await client.chat(endpoint, str(params.get(&"prompt", "")),
		str(params.get(&"agent", "")).strip_edges(), conversation)
	if str(r.conversation_id) != "":
		_last_conversation = str(r.conversation_id)
	var data := {"outcome": r.outcome, "status": r.status, "agent": r.agent_name, "provider": r.provider,
		"model": r.model, "tokens_in": r.tokens_in, "tokens_out": r.tokens_out,
		"conversation": r.conversation_id, "reply": str(r.text).left(SHOWN_CHARS)}
	if r.outcome != "answered":
		context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
		return
	if str(r.warning) != "" or not r.done:
		context.done(CapabilityResult.partial(data, str(r.warning) if str(r.warning) != "" else "the stream ended before [DONE]"))
		return
	context.done(CapabilityResult.pass_(data))
