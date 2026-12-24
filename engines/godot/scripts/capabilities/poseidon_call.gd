class_name PoseidonCallCapability
extends Capability


# "Poseidon: Call Tool" (I-0457): one MCP tool through Poseidon on the chosen
# Cluster, with the sign-in token. The arguments and the result are shown in
# the result pane only; PoseidonClient logs neither.
#
# PASS    the tool answered without isError
# PARTIAL the tool answered with isError (its own failure)
# FAIL    not signed in, no Cluster that counts, the arguments are not a JSON
#         object, or Poseidon refused or could not be reached


func id() -> StringName:
	return &"pantheon.poseidon.call"


func display_name() -> String:
	return "Poseidon: Call Tool"


func category() -> StringName:
	return &"pantheon"


func description() -> String:
	return "Call one MCP tool through Poseidon on the chosen Cluster (tools/call). The arguments and result stay out of the log."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"pantheon.poseidon.servers"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{"name": &"server", "type": TYPE_STRING, "default": "weather", "required": true, "hint": "Server codename"},
		{"name": &"tool", "type": TYPE_STRING, "default": "get_forecast", "required": true, "hint": "Tool name, from Poseidon: MCP Servers"},
		{"name": &"arguments", "type": TYPE_STRING, "multiline": true, "default": "{\"location\": \"Paris\"}", "required": false,
			"hint": "The tool's arguments as a JSON object. Never written to the log."},
	]


func run_async(params: Dictionary, context) -> void:
	var endpoint := Clusters.call_endpoint()
	if endpoint == "":
		context.done(CapabilityResult.fail("not signed in, or no Cluster that counts: run Sign in by E-mail, then Cluster"))
		return
	var raw := str(params.get(&"arguments", "")).strip_edges()
	var args: Variant = {} if raw == "" else JSON.parse_string(raw)
	if not args is Dictionary:
		context.done(CapabilityResult.fail("arguments must be a JSON object"))
		return
	var client := PoseidonClient.new(AuthSession.network().get_json, AuthSession.network().post_json,
		AuthSession.token_provider(), AuthSession.request_id_provider())
	var server := str(params.get(&"server", "weather")).strip_edges()
	var r: Dictionary = await client.rpc(endpoint, server, "tools/call", {"name": str(params.get(&"tool", "")).strip_edges(), "arguments": args})
	var data := {"outcome": r.outcome, "status": r.status, "is_error": r.is_error, "result": PoseidonClient.text_of(r.result).left(2000)}
	if r.outcome != "ok":
		context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
	elif r.is_error:
		context.done(CapabilityResult.partial(data, "the tool reported an error"))
	else:
		context.done(CapabilityResult.pass_(data))
