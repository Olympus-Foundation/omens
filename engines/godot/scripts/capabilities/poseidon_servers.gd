class_name PoseidonServersCapability
extends Capability


# "Poseidon: MCP Servers" (I-0457): the MCP servers this Identity may use
# through Poseidon on the chosen Cluster, and the tools of one of them.
# PoseidonClient logs omens.poseidon.*; this capability adds no event.
#
# PASS    servers listed, and the chosen server's tools listed
# PARTIAL servers listed, but the chosen server's tools were not
# FAIL    not signed in, no Cluster that counts, or Poseidon refused or could
#         not be reached


func id() -> StringName:
	return &"pantheon.poseidon.servers"


func display_name() -> String:
	return "Poseidon: MCP Servers"


func category() -> StringName:
	return &"pantheon"


func description() -> String:
	return "List the MCP servers Poseidon offers this Identity on the chosen Cluster (GET /v1/poseidon/mcp/servers), and one server's tools (tools/list)."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"grid.cluster.select"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{"name": &"server", "type": TYPE_STRING, "default": "weather", "required": true,
			"hint": "Codename of the server whose tools to list (weather needs no credential)"},
	]


func run_async(params: Dictionary, context) -> void:
	var endpoint := Clusters.call_endpoint()
	if endpoint == "":
		context.done(CapabilityResult.fail("not signed in, or no Cluster that counts: run Sign in by E-mail, then Cluster"))
		return
	var client := PoseidonClient.new(AuthSession.network().get_json, AuthSession.network().post_json,
		AuthSession.token_provider(), AuthSession.request_id_provider())
	var listed: Dictionary = await client.list_servers(endpoint)
	var data := {"outcome": listed.outcome, "status": listed.status, "count": listed.servers.size()}
	for row in listed.servers:
		data["server_" + str(row.codename)] = "%s · auth %s" % [row.description.left(80), row.auth if row.auth != "" else "?"]
	if listed.outcome != "ok":
		context.done(CapabilityResult.fail("%s: %s" % [listed.outcome, listed.reason], data))
		return
	var server := str(params.get(&"server", "weather")).strip_edges()
	var tools: Dictionary = await client.rpc(endpoint, server, "tools/list")
	data["tools_outcome"] = tools.outcome
	var rows: Variant = tools.result.get("tools", [])
	var names := PackedStringArray()
	for tool in (rows if rows is Array else []):
		if tool is Dictionary:
			names.append(str(tool.get("name", "?")))
	data["tools_" + server] = ", ".join(names)
	if tools.outcome == "ok" and not names.is_empty():
		context.done(CapabilityResult.pass_(data))
	else:
		context.done(CapabilityResult.partial(data, "tools/list on %s: %s %s" % [server, tools.outcome, tools.reason]))
