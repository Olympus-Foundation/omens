class_name GridClustersListCapability
extends Capability


# "List Clusters": the Clusters the signed-in Identity may use, read from the
# node it signed in to (GET /v1/grid/clusters/me). The listing is kept for
# this session (Clusters), so "Cluster" can offer its Live rows and honor a
# saved choice the node lists again. ClusterRegistryClient logs
# omens.grid.clusters.list; this capability adds no event of its own.
#
# PASS    the node answered with one Cluster or more
# PARTIAL the node answered with none
# FAIL    not signed in, refused, or the node could not be reached


func id() -> StringName:
	return &"grid.clusters.list"


func display_name() -> String:
	return "List Clusters"


func category() -> StringName:
	return &"grid"


func description() -> String:
	return "List the Clusters this Identity may use, from the node it signed in to: name, domain, status, runtime and region."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"auth.login.email"]


func run_async(_params: Dictionary, context) -> void:
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first"))
		return
	var client := ClusterRegistryClient.new(AuthSession.network().get_json, AuthSession.token_provider(),
		AuthSession.request_id_provider())
	var r: Dictionary = await client.list_mine(AuthSession.api_base())
	if r.outcome == "ok":
		Clusters.note_listed(AuthSession.api_base(), r.clusters)
	var data := {"outcome": r.outcome, "status": r.status, "node": r.node, "count": r.count}
	var clusters: Array = r.clusters
	for i in clusters.size():
		data["cluster_%d" % (i + 1)] = _line(clusters[i])
	if r.outcome != "ok":
		context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
	elif r.count == 0:
		context.done(CapabilityResult.partial(data, "the node lists no Cluster for this Identity"))
	else:
		context.done(CapabilityResult.pass_(data))


# One Cluster on one line: label · domain · status · runtime/region.
static func _line(row: Dictionary) -> String:
	var label := str(row.get("clusterName", row.get("name", "?")))
	var where := "%s/%s" % [row.get("runtime", "?"), row.get("region", "?")]
	return " · ".join(PackedStringArray([label, str(row.get("domain", "no domain")), str(row.get("status", "?")), where]))
