class_name ClusterRegistryClient
extends RefCounted


# The Clusters the signed-in Identity may use, read from the node it signed in
# to: the first half of ClusterRegistry (Constitution §6.1, realm selection).
# The same route iris' clients read (gpt lib/clusters.ts, portal Clusters).
#
#   GET <api base>/grid/clusters/me
#       x-user-identity: the access token, no Bearer prefix
#   → {clusters: [row...], count, node}, wrapped by the node as {statusCode, result}
#
# A row's domain is the Cluster's one identity; its endpointUrl is the way in
# (the Cluster's Ares). The node lists the caller's own Clusters on this node
# and the platform's canonical ones (the local dev Cluster among them).
#
# Hard Rule 3: takes a token provider and asks it on each call. The network and
# the request id are injected, so every path runs without a node:
#   fetch          : func(url, headers: Dictionary) -> {ok, status, body, headers, cause}
#   token_provider : func() -> String, "" when there is no session
#   request_id     : func() -> String
#
# Logs omens.grid.clusters.list: outcome, status, count, and omens' own reason.
# Never a token, a row's ids, a domain or the node's refusal text.


const PATH := "/grid/clusters/me"
# Attribution label only, as for sign-in; the node does not enforce it.
const DEVELOPER_KEY := "omens-godot"
# What a row keeps. The record, owner and request ids stay out.
const ROW_FIELDS: Array[String] = ["clusterName", "name", "domain", "endpointUrl", "status",
	"runtime", "region", "pantheonVersion", "liveAt", "errorMessage"]

var _fetch: Callable
var _token: Callable
var _request_id: Callable


func _init(fetch: Callable, token_provider: Callable, request_id: Callable) -> void:
	_fetch = fetch
	_token = token_provider
	_request_id = request_id


static func url(api_base: String) -> String:
	return api_base + PATH


# Returns {outcome, status, reason, clusters: Array[Dictionary], count, node};
# outcome is
#   ok          the node answered (clusters may be empty)
#   signed-out  no node or no token; nothing was sent
#   refused     the node said no (status, reason)
#   unreachable no answer (reason = the cause)
func list_mine(api_base: String) -> Dictionary:
	var out := {"outcome": "signed-out", "status": 0, "reason": "", "clusters": [], "count": 0, "node": ""}
	if api_base == "":
		out.reason = "no node: sign in first"
		return _logged(out)
	var token: String = await _token.call()
	if token == "":
		out.reason = "no session: sign in first"
		return _logged(out)
	var headers := {"X-Request-ID": str(_request_id.call()), "x-developer-key": DEVELOPER_KEY,
		"x-user-identity": token}
	var answer: Dictionary = await _fetch.call(url(api_base), headers)
	var read := EmailSignIn.read_answer(answer)
	out.outcome = read.outcome
	out.status = read.status
	out.reason = read.reason
	if read.outcome == "ok":
		var result: Dictionary = read.result
		var rows: Variant = result.get("clusters", [])
		var clusters: Array[Dictionary] = []
		if rows is Array:
			for row in rows:
				if row is Dictionary:
					clusters.append(_keep(row))
		out.clusters = clusters
		out.count = clusters.size()
		out.node = str(result.get("node", ""))
	return _logged(out)


static func _keep(row: Dictionary) -> Dictionary:
	var kept := {}
	for field in ROW_FIELDS:
		var value: Variant = row.get(field)
		if value != null and str(value) != "":
			kept[field] = str(value)
	return kept


# A refusal's reason is the node's text and can name the caller (grid answers
# "Identity not found for sub: ..."), so the log keeps only its status; the
# reason goes back to the caller. Other reasons are omens' own words.
static func _logged(out: Dictionary) -> Dictionary:
	var props := {"outcome": out.outcome, "status": out.status, "count": out.count}
	if out.reason != "" and out.outcome != "refused":
		props["reason"] = out.reason
	if out.outcome == "ok":
		Log.info(&"omens.grid.clusters.list", props)
	else:
		Log.warn(&"omens.grid.clusters.list", props)
	return out
