class_name AuthLoginEmailCapability
extends Capability


# "Sign in by E-mail": sign in to the Guardians of Olympus app on the node that
# proved itself (run "Olympus-Grid Node" first). Two runs:
#   1. the address only: the node e-mails a code
#   2. the code: the code is traded for a session
# AuthSession and EmailSignIn log the business events (omens.auth.*); this
# capability adds none, and its result never carries the address or a token.
#
# PASS    signed in
# PARTIAL code sent (run again with it), or the address is on the waitlist
# FAIL    no verified node, no code requested, or the node said no


func id() -> StringName:
	return &"auth.login.email"


func display_name() -> String:
	return "Sign in by E-mail"


func category() -> StringName:
	return &"auth"


func description() -> String:
	return "Sign in to Guardians of Olympus on the node that passed the handshake: run once with the address to get a code by e-mail, then again with the code."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"auth.node.pick"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{
			"name": &"email",
			"type": TYPE_STRING,
			"default": "",
			"required": false,
			"hint": "Run 1: the address to send a code to",
		},
		{
			"name": &"code",
			"type": TYPE_STRING,
			"default": "",
			"required": false,
			"hint": "Run 2: the code from the e-mail",
		},
	]


func run_async(params: Dictionary, context) -> void:
	var code := str(params.get(&"code", "")).strip_edges()
	var email := str(params.get(&"email", "")).strip_edges()
	var node := IdentityNodes.verified_node()
	var data := {"node": node.get("endpoint", ""), "node_verdict": node.get("verdict", ""),
		"surface": EmailSignIn.url_key_for_this_surface()}
	if code != "":
		var v: Dictionary = await AuthSession.verify_code(code)
		data.merge({"step": "verify", "outcome": v.outcome, "status": v.status, "account_status": v.account_status})
		if v.outcome == "signed-in":
			data["expires_in_s"] = AuthSession.expires_in()
			context.done(CapabilityResult.pass_(data))
		else:
			context.done(CapabilityResult.fail("%s: %s" % [v.outcome, v.reason], data))
		return
	if email == "":
		context.done(CapabilityResult.fail("give the address (run 1) or the e-mailed code (run 2)", data))
		return
	context.progress("Asking the node to e-mail a code")
	var r: Dictionary = await AuthSession.request_code(email)
	data.merge({"step": "request", "outcome": r.outcome, "status": r.status})
	match r.outcome:
		"code-sent":
			data["expires_in_s"] = r.expires_in
			context.done(CapabilityResult.partial(data, "code sent: run again with the code from the e-mail"))
		"waitlisted":
			context.done(CapabilityResult.partial(data, "on the Guardians of Olympus waitlist: no code until the address is approved"))
		_:
			context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
