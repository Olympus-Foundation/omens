class_name ClustersService
extends Node


# Autoload: Clusters (Constitution §6.1, realm selection).
#
# The Cluster this session uses: the person's choice when the node has listed
# it again in this session, else the node's default. ClusterRules holds the
# rules; this holds the state.
#
# Kept on the device (user://cluster_choice.json): the saved choice, an
# endpoint, a domain and a label. Never a token, a row's ids or a key.
# In memory only: this session's listing, and the node it came from. A listing
# counts only while the session is still with that node, so signing out, or
# signing in to another node, sets it aside.
#
# Logs omens.grid.cluster.choice when the choice changes: the source and
# whether it counts. Never a domain or an endpoint, as for the listing.


const STATE_PATH := "user://cluster_choice.json"

var _saved: Dictionary = {}
# This session's listing from the signed-in node: rows, and the API base they
# came from. Memory only.
var _listed: Array = []
var _listed_from: String = ""


func _ready() -> void:
	_load_state()
	Log.info(&"omens.grid.clusters.ready", {"saved": not _saved.is_empty()})


# Records a listing the signed-in node gave in this session.
func note_listed(api_base: String, rows: Array) -> void:
	_listed = rows.duplicate(true)
	_listed_from = api_base


# This session's listing, or null when the signed-in node has not answered.
func listed() -> Variant:
	if _listed_from == "" or _listed_from != AuthSession.api_base():
		return null
	return _listed


# The rows the person may choose from: Live, with an endpoint, listed in this
# session by the signed-in node.
func choosable() -> Array[Dictionary]:
	var rows: Variant = listed()
	return ClusterRules.choosable(rows if rows is Array else [])


# The Cluster in use: ClusterRules.resolve() over the saved choice, this
# session's listing and the default the verified node's listing names.
func current() -> Dictionary:
	return ClusterRules.resolve(_saved, listed(), default_cluster())


# The default Cluster the cosmos-logos listing names for the node proved last
# in this session; "" when that handshake named none, or when a session is
# held with another node. Signed out, it is shown but cannot count: nothing
# is listed without a session.
func default_cluster() -> String:
	var node := IdentityNodes.verified_node()
	var endpoint := str(node.get("endpoint", ""))
	var base := AuthSession.api_base()
	if endpoint == "" or (base != "" and not ClustersService.same_node(base, endpoint)):
		return ""
	return str(node.get("default_cluster", ""))


# Where a call to a god goes now: the endpoint of the Cluster in use, when a
# session is held, the Cluster counts and its endpoint is https:443; else "".
# The one place that decides where the sign-in token may be sent (I-0439.3).
func call_endpoint() -> String:
	if not AuthSession.signed_in():
		return ""
	var now := current()
	var endpoint := str(now.endpoint)
	return endpoint if now.counts and ClusterRules.secure_endpoint(endpoint) else ""


# True when the API base hangs from this node endpoint: the endpoint itself,
# or the endpoint then "/". A longer host that merely starts the same way
# (eos 031248 O3) is another node.
static func same_node(api_base: String, endpoint: String) -> bool:
	return endpoint != "" and (api_base == endpoint or api_base.begins_with(endpoint + "/"))


# Chooses a Cluster by its label, only from this session's choosable rows.
# Returns the new current(), or {} when the label is not choosable now.
func choose(label: String) -> Dictionary:
	for row in choosable():
		if ClusterRules.label(row) == label:
			_saved = ClusterRules.saved_from(row)
			_save_state()
			return _changed()
	Log.warn(&"omens.grid.cluster.choice", {"outcome": "not-choosable"})
	return {}


# Forgets the saved choice: the node's default is used.
func use_default() -> Dictionary:
	_saved = {}
	_save_state()
	return _changed()


func has_saved_choice() -> bool:
	return not _saved.is_empty()


# ─── Internals ───────────────────────────────────────────────────────────────


func _changed() -> Dictionary:
	var now := current()
	Log.info(&"omens.grid.cluster.choice", {"outcome": "set", "source": now.source, "counts": now.counts})
	return now


func _load_state() -> void:
	if not FileAccess.file_exists(STATE_PATH):
		return
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(STATE_PATH))
	if parsed is Dictionary and parsed.get("saved") is Dictionary:
		var saved: Dictionary = parsed.saved
		for key in ["endpointUrl", "domain", "label"]:
			if saved.has(key):
				_saved[key] = str(saved[key])


func _save_state() -> void:
	var file := FileAccess.open(STATE_PATH, FileAccess.WRITE)
	if file == null:
		return
	file.store_string(JSON.stringify({"saved": _saved}))
