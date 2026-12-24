class_name ClusterRules
extends RefCounted


# Which Cluster counts, from a saved choice, the node's listing in this
# session and the node's default (Constitution §6.1, realm selection). The
# same rules as the Agent's cluster picker (iris agent clusterStore.ts):
#
#   - A Cluster can be chosen only when it is Live and has an endpoint
#     (its Ares) on https, port 443. Any other row is shown but never chosen:
#     omens sends the sign-in token there (I-0439), so the way in must be TLS
#     on the standard port, with no user information in the address (ares
#     015624, eos 031248 O2; the rule grid #19 applies to node tokens).
#   - A saved choice is read back from the device, so it counts only once the
#     node this session signed in to has listed that endpoint again, Live, in
#     this session. Until then the node's default is used.
#   - Omens keeps its own node trust (ADR-015): nothing here pins a key or
#     trusts an endpoint on first use. The listing is trusted because it came
#     from the node that proved itself in the handshake, with the session's
#     token.
#
# Pure functions: the Clusters autoload holds the state and calls these.


const LIVE := "Live"


# Live, with an endpoint on https, port 443.
static func eligible(row: Dictionary) -> bool:
	return str(row.get("status", "")) == LIVE and secure_endpoint(str(row.get("endpointUrl", "")))


# True for https://<host>[:443][/path] with a plain host: no other scheme,
# no other port, no user information, no query or fragment.
static func secure_endpoint(url: String) -> bool:
	var s := url.strip_edges()
	if not s.to_lower().begins_with("https://"):
		return false
	var rest := s.substr(8)
	var slash := rest.find("/")
	var authority := rest if slash < 0 else rest.left(slash)
	if authority == "" or authority.contains("@") or s.contains("?") or s.contains("#"):
		return false
	var host := authority
	var colon := authority.rfind(":")
	if colon >= 0:
		if authority.substr(colon + 1) != "443":
			return false
		host = authority.left(colon)
	if host == "" or host.begins_with(".") or host.ends_with("."):
		return false
	for c in host.to_lower():
		if not (c in "abcdefghijklmnopqrstuvwxyz0123456789.-"):
			return false
	return true


# An endpoint as compared: trimmed, no trailing slash, lower case.
static func endpoint_key(url: String) -> String:
	var s := url.strip_edges().to_lower()
	while s.ends_with("/"):
		s = s.left(-1)
	return s


# A domain as compared: no scheme, no path, lower case. The node's default
# names a URL (https://<domain>); a row names the bare domain.
static func domain_key(value: String) -> String:
	var s := value.strip_edges().to_lower()
	for scheme in ["https://", "http://"]:
		if s.begins_with(scheme):
			s = s.substr(scheme.length())
	var slash := s.find("/")
	if slash >= 0:
		s = s.left(slash)
	return s


# What the person sees for one row: its name, then its domain.
static func label(row: Dictionary) -> String:
	var name := str(row.get("clusterName", row.get("name", "")))
	var domain := str(row.get("domain", ""))
	if name == "":
		return domain
	return name if domain == "" else "%s · %s" % [name, domain]


# The listed rows that can be chosen, in the node's order.
static func choosable(listed: Array) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for row in listed:
		if row is Dictionary and eligible(row):
			out.append(row)
	return out


# What is kept on the device for a choice: the endpoint it is matched by, and
# the name and domain to show while it waits for the node. No ids.
static func saved_from(row: Dictionary) -> Dictionary:
	return {"endpointUrl": str(row.get("endpointUrl", "")), "domain": str(row.get("domain", "")),
		"label": label(row)}


# The Cluster in use. listed is this session's listing from the signed-in
# node, or null when the node has not answered in this session. Returns
#   source    chosen | default | none
#   counts    true when the Cluster is Live and the node listed it this session
#   label, domain, endpoint   of the Cluster in use ("" when none)
#   why       one line when counts is false, or when a saved choice was passed over
#   saved     the saved choice's label when it does not count ("" otherwise)
static func resolve(saved: Dictionary, listed: Variant, default_cluster: String) -> Dictionary:
	var out := {"source": "none", "counts": false, "label": "", "domain": "", "endpoint": "", "why": "", "saved": ""}
	var rows: Array = listed if listed is Array else []
	var answered := listed is Array
	var saved_key := endpoint_key(str(saved.get("endpointUrl", "")))
	if saved_key != "":
		for row in choosable(rows):
			if endpoint_key(str(row.endpointUrl)) == saved_key:
				return _use(out, "chosen", row)
		out.saved = str(saved.get("label", saved.get("domain", "")))
		if not answered:
			out.why = "the saved choice waits for the node to list it in this session: list the Clusters"
		else:
			out.why = "the node did not list the saved choice Live in this session"
	var default_key := domain_key(default_cluster)
	if default_key == "":
		if out.why == "":
			out.why = "the node names no default Cluster: choose one"
		return out
	for row in rows:
		if row is Dictionary and domain_key(str(row.get("domain", ""))) == default_key:
			if eligible(row):
				return _use(out, "default", row)
			out.source = "default"
			out.label = label(row)
			out.domain = str(row.get("domain", ""))
			out.why = _join(out.why, "the node's default Cluster is not Live with an endpoint")
			return out
	out.source = "default"
	out.label = default_key
	out.domain = default_key
	if not answered:
		out.why = _join(out.why, "the node's default, not yet listed in this session: list the Clusters")
	else:
		out.why = _join(out.why, "the node did not list its own default Cluster")
	return out


static func _use(out: Dictionary, source: String, row: Dictionary) -> Dictionary:
	out.source = source
	out.counts = true
	out.label = label(row)
	out.domain = str(row.get("domain", ""))
	var endpoint := str(row.get("endpointUrl", "")).strip_edges()
	while endpoint.ends_with("/"):
		endpoint = endpoint.left(-1)
	out.endpoint = endpoint
	return out


static func _join(a: String, b: String) -> String:
	return b if a == "" else "%s; %s" % [a, b]
