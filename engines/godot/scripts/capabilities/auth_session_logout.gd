class_name AuthSessionLogoutCapability
extends Capability


# "Log Out": revoke the session's tokens on the node and forget them.
# AuthSession logs omens.auth.session.logout and omens.auth.session.ended.
#
# PASS    signed out (or there was no session)


func id() -> StringName:
	return &"auth.session.logout"


func display_name() -> String:
	return "Log Out"


func category() -> StringName:
	return &"auth"


func description() -> String:
	return "Revoke the session's tokens on the node and clear the session on this device."


func requires_network() -> bool:
	return true


func run_async(_params: Dictionary, context) -> void:
	var was_signed_in := AuthSession.signed_in()
	await AuthSession.sign_out()
	context.done(CapabilityResult.pass_({"was_signed_in": was_signed_in, "signed_in": AuthSession.signed_in()}))
