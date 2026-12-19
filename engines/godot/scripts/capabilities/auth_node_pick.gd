class_name AuthNodePickCapability
extends Capability


# "Olympus-Grid Node" (ADR-015): choose a node and watch it prove itself
# against the signed manifest. Handshake only: no sign-in, no token, no
# ledger row. The handshake logs its own business events
# (omens.identity.node.*); this capability adds none.
#
# PASS    green from a fresh copy of the signed manifest (the node's own or the public one)
# PARTIAL amber, or green that rests on a cached or shipped copy
# FAIL    red, with its reason


func id() -> StringName:
	return &"auth.node.pick"


func display_name() -> String:
	return "Olympus-Grid Node"


func category() -> StringName:
	return &"auth"


func description() -> String:
	return "Choose an Olympus-Grid node and run the cosmos-logos handshake: the signed manifest, the listing, the node's own manifest and a fresh proof of possession. Validates only; it does not sign in."


func requires_network() -> bool:
	return true


func parameter_schema() -> Array[Dictionary]:
	var choices := IdentityNodes.choices()
	var current := IdentityNodes.chosen()
	var schema: Array[Dictionary] = [
		{
			"name": &"node",
			"type": TYPE_STRING,
			"choices": choices,
			"default": current if choices.has(current) else choices[0],
			"required": true,
			"hint": "A node the signed manifest lists, a developer preset (developer builds only), or a custom URL",
		},
		{
			"name": &"custom_url",
			"type": TYPE_STRING,
			"default": IdentityNodes.custom_url(),
			"required": false,
			"hint": "https base URL of a node, used only with Custom URL",
		},
	]
	if IdentityNodes.has_developer_preview():
		schema.append({
			"name": &"preview",
			"type": TYPE_STRING,
			"multiline": true,
			"default": "",
			"required": false,
			"hint": "Developer build only: paste a preview file for this run. Never stored.",
		})
	return schema


func run_async(params: Dictionary, context) -> void:
	var choice := str(params.get(&"node", IdentityNodesService.CUSTOM))
	var url := str(params.get(&"custom_url", ""))
	var r: Dictionary = await IdentityNodes.run_handshake(choice, url, str(params.get(&"preview", "")))
	var data := {
		"verdict": r.verdict,
		"endpoint": r.endpoint,
		"fingerprint": r.fingerprint,
		"code_digest": r.code_digest,
		"manifest_serial": r.serial,
		"manifest_source": r.source,
		"trust": r.trust,
		"default_cluster": r.default_cluster,
		"steps": r.steps,
	}
	var fresh: bool = r.source == "node" or r.source == "public"
	if r.trust != "" and r.trust != "signed":
		data["mark"] = "DEVELOPER PREVIEW: unsigned, never counts for a gate"
	if r.color == "green" and fresh and r.trust == "signed":
		context.done(CapabilityResult.pass_(data))
	elif r.color == "red":
		var why := str(r.verdict)
		var preview := str(params.get(&"preview", "")).strip_edges()
		if why == "manifest-untrusted" and preview == "" and IdentityNodes.has_developer_preview():
			why += " (developer build: no preview pasted, and this build holds no signed manifest)"
		elif r.trust == "unsigned" and why == "key-mismatch":
			if preview == "" and IdentityNodes.is_preset(choice):
				why += " (the developer preset (%s) does not list the key this node serves now: refresh it from grid's cosmos-logos.json, or paste the newest preview file, and run again)" % r.unsigned_source
			else:
				why += " (the preview you pasted (%s) does not list the key this node serves now: paste the newest preview file and run again)" % r.unsigned_source
		context.done(CapabilityResult.fail(why, data))
	else:
		var note := str(r.verdict)
		if r.color == "green":
			note = "%s: unsigned preview, developer build; code unverifiable (no signed release source)" % r.verdict if r.trust != "signed" else "verified from a %s copy, not a fresh one" % r.source
		context.done(CapabilityResult.partial(data, note))
