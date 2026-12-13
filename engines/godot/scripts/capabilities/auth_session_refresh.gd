class_name AuthSessionRefreshCapability
extends Capability


# "Refresh Session": refresh the signed-in session now, and set how often it
# refreshes on its own. Each refresh, by hand or by the timer, logs
# omens.auth.session.refresh with its trigger, so the auth flow shows in the
# log as it happens. This capability adds no event of its own.
#
# PASS    refreshed (and the interval set)
# PARTIAL the node could not be reached; the session is kept
# FAIL    not signed in, or the node refused (the session ends)


func id() -> StringName:
	return &"auth.session.refresh"


func display_name() -> String:
	return "Refresh Session"


func category() -> StringName:
	return &"auth"


func description() -> String:
	return "Refresh the signed-in session now, and set the automatic refresh: 0 refreshes a minute before the token expires; N refreshes every N seconds (at least 10), to watch it in the log."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"auth.login.email"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{
			"name": &"auto_refresh_s",
			"type": TYPE_INT,
			"default": AuthSession.auto_refresh_every(),
			"required": false,
			"hint": "0: a minute before expiry. N: every N seconds (min 10).",
		},
	]


func run_async(params: Dictionary, context) -> void:
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first"))
		return
	var r: Dictionary = await AuthSession.refresh_now()
	AuthSession.set_auto_refresh(int(params.get(&"auto_refresh_s", 0)))
	var data := {"outcome": r.outcome, "status": r.status, "expires_in_s": AuthSession.expires_in(),
		"auto_refresh_every_s": AuthSession.auto_refresh_every(), "next_refresh_in_s": AuthSession.next_refresh_in()}
	match r.outcome:
		"signed-in":
			context.done(CapabilityResult.pass_(data))
		"unreachable":
			context.done(CapabilityResult.partial(data, "node unreachable: session kept"))
		_:
			context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
