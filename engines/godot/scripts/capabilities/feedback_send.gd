class_name FeedbackSendCapability
extends Capability


# "Send Feedback" (I-0446 item 2): the person's feedback, with this run's
# session log, to Delphi on the node this session signed in to (app key
# olympus-omens). DelphiFeedbackClient logs omens.delphi.feedback; the
# feedback text itself is never logged and never shown back in the result.
#
# PASS    Delphi took it (the thread id is shown)
# FAIL    not signed in, nothing to send, or the node refused or could not be
#         reached


const SEVERITIES: Array[String] = ["(none)", "Low", "Medium", "High", "Critical"]


func id() -> StringName:
	return &"feedback.send"


func display_name() -> String:
	return "Send Feedback"


func category() -> StringName:
	return &"feedback"


func description() -> String:
	return "Send feedback to Delphi with this run's session log (redacted: no token, key or e-mail address). Goes to the node you signed in to."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"auth.login.email"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{"name": &"feedback", "type": TYPE_STRING, "multiline": true, "default": "", "required": false,
			"hint": "What happened, or what you want. Sent to Delphi only; never written to the log."},
		{"name": &"severity", "type": TYPE_STRING, "choices": SEVERITIES, "default": SEVERITIES[0], "required": true,
			"hint": "Optional severity for Delphi's queue"},
		{"name": &"include_log", "type": TYPE_BOOL, "default": true, "required": false,
			"hint": "Attach this run's session log (the harness log, redacted)"},
	]


func run_async(params: Dictionary, context) -> void:
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first"))
		return
	var client := DelphiFeedbackClient.new(AuthSession.network().post_json, AuthSession.token_provider(),
		AuthSession.request_id_provider())
	var session_log := Log.export_text() if bool(params.get(&"include_log", true)) else ""
	var device := "%s %s" % [OS.get_name(), OS.get_model_name()]
	var r: Dictionary = await client.submit(AuthSession.api_base(), str(params.get(&"feedback", "")),
		str(params.get(&"severity", "")), session_log, BuildInfo.sha_short, device)
	var data := {"outcome": r.outcome, "status": r.status, "thread_id": r.thread_id,
		"app_key": DelphiFeedbackClient.APP_KEY, "log_bytes": r.log_bytes}
	if r.outcome == "submitted":
		context.done(CapabilityResult.pass_(data))
	else:
		context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
