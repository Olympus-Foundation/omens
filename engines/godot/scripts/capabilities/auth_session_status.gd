class_name AuthSessionStatusCapability
extends Capability


# "Session Status": what AuthSession holds now. Reads only; no network, no
# log event. Never shows a token.
#
# PASS    signed in
# PARTIAL a code was requested and not yet used
# FAIL    signed out


func id() -> StringName:
	return &"auth.session.status"


func display_name() -> String:
	return "Session Status"


func category() -> StringName:
	return &"auth"


func description() -> String:
	return "Show the session: signed in or not, the node, seconds to expiry and to the next automatic refresh."


func run_async(_params: Dictionary, context) -> void:
	var node := IdentityNodes.verified_node()
	var data := {"signed_in": AuthSession.signed_in(), "code_pending": AuthSession.has_pending_code(),
		"node": node.get("endpoint", ""), "node_verdict": node.get("verdict", ""),
		"expires_in_s": AuthSession.expires_in(), "auto_refresh_every_s": AuthSession.auto_refresh_every(),
		"next_refresh_in_s": AuthSession.next_refresh_in()}
	if AuthSession.signed_in():
		context.done(CapabilityResult.pass_(data))
	elif AuthSession.has_pending_code():
		context.done(CapabilityResult.partial(data, "code requested: run Sign in by E-mail with the code"))
	else:
		context.done(CapabilityResult.fail("signed out", data))
