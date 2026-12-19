class_name GridClusterSelectCapability
extends Capability


# "Cluster": shows the Cluster this session uses and lets the person change
# it, by the Agent's cluster picker rules (ClusterRules): only a Live Cluster
# with an endpoint can be chosen, and a saved choice counts only once the
# signed-in node lists it again in this session. Each run asks the node again
# (GET /v1/grid/clusters/me), so a choice is checked against a fresh listing.
# ClusterRegistryClient logs the listing and Clusters logs a change of choice;
# this capability adds no event of its own.
#
# PASS    the Cluster in use counts
# PARTIAL the node answered, but no Cluster counts (none Live, or no default)
# FAIL    not signed in, the node could not be asked, or the choice is not
#         choosable now


const KEEP := "Keep current"
const DEFAULT := "Node default"


func id() -> StringName:
	return &"grid.cluster.select"


func display_name() -> String:
	return "Cluster"


func category() -> StringName:
	return &"grid"


func description() -> String:
	return "Show the Cluster this session uses, and change it. Only a Live Cluster with an endpoint, listed by the signed-in node in this session, can be chosen; a saved choice counts only once the node lists it again."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"auth.login.email"]


func parameter_schema() -> Array[Dictionary]:
	var choices: Array[String] = [KEEP, DEFAULT]
	for row in Clusters.choosable():
		choices.append(ClusterRules.label(row))
	return [
		{
			"name": &"cluster",
			"type": TYPE_STRING,
			"choices": choices,
			"default": KEEP,
			"required": true,
			"hint": "Keep current shows the Cluster in use. Run List Clusters (or this) once to offer the node's Live Clusters.",
		},
	]


func run_async(params: Dictionary, context) -> void:
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first", _data(Clusters.current())))
		return
	var client := ClusterRegistryClient.new(AuthSession.network().get_json, AuthSession.token_provider(),
		AuthSession.request_id_provider())
	var r: Dictionary = await client.list_mine(AuthSession.api_base())
	if r.outcome != "ok":
		var shown := _data(Clusters.current())
		shown["listing"] = r.outcome
		context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], shown))
		return
	Clusters.note_listed(AuthSession.api_base(), r.clusters)
	var pick := str(params.get(&"cluster", KEEP))
	var now: Dictionary
	if pick == DEFAULT:
		now = Clusters.use_default()
	elif pick != KEEP:
		now = Clusters.choose(pick)
		if now.is_empty():
			var data := _data(Clusters.current())
			context.done(CapabilityResult.fail("not choosable now: the node did not list it Live with an endpoint", data))
			return
	else:
		now = Clusters.current()
	var data := _data(now)
	if now.counts:
		context.done(CapabilityResult.pass_(data))
	else:
		context.done(CapabilityResult.partial(data, str(now.why)))


# The Cluster in use, then what can be chosen.
static func _data(now: Dictionary) -> Dictionary:
	var data := {
		"current": now.label if now.label != "" else "(none)",
		"source": now.source,
		"counts": now.counts,
		"endpoint": now.endpoint,
	}
	if now.why != "":
		data["why"] = now.why
	if now.saved != "":
		data["saved_choice"] = now.saved
	var rows := Clusters.choosable()
	data["choosable"] = rows.size()
	for i in rows.size():
		data["choice_%d" % (i + 1)] = ClusterRules.label(rows[i])
	return data
