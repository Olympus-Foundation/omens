extends NodeHandshake


# DEVELOPER BUILDS ONLY (ADR-015 §6). Release export presets exclude this
# folder, and CI fails a release pack that contains it. Nothing in release code
# names this script's class; IdentityNodes loads it by path only when present.
#
# Preview: the text of a preview file (the canonical manifest's shape, listing
# scratch nodes, unsigned) pasted into the harness for one session. A node it
# lists ends `verified-preview`, never `verified`. Wherever the signed manifest
# lists an endpoint, the signed manifest alone decides (the base class asks it
# first). Preview never touches the serial floor or the cached copy, and is
# never persisted or fetched from a network.


const DEVELOPER_BUILD_MARKER := "omens-developer-build-only"

var _preview_nodes: Array = []
var _preview_code: Dictionary = {}
var _preview_serial: int = -1


func _init(fetch: Callable, sleep: Callable, jitter: Callable, preview_text: String) -> void:
	super(fetch, sleep, jitter)
	var parsed: Variant = NodeTrust.parse_json(preview_text)
	if parsed is Dictionary and parsed.get("metadata") is Dictionary:
		var serial: Variant = parsed.metadata.get("serial")
		if (serial is float or serial is int) and float(serial) == floorf(float(serial)):
			_preview_serial = int(serial)
	if parsed is Dictionary and parsed.get("code") is Dictionary:
		_preview_code = parsed.code
	if parsed is Dictionary and parsed.get("nodes") is Array:
		for node in parsed.nodes:
			if node is Dictionary and NodeTrust.canonical_endpoint(str(node.get("endpoint", ""))) == str(node.get("endpoint", "")):
				_preview_nodes.append(node)


# The first node the preview lists, for a developer who types no URL.
func first_endpoint() -> String:
	return str(_preview_nodes[0].get("endpoint", "")) if not _preview_nodes.is_empty() else ""


func preview_count() -> int:
	return _preview_nodes.size()


func _may_continue_unsigned() -> bool:
	return not _preview_nodes.is_empty()


func _find_unsigned_node(base: String) -> Dictionary:
	return NodeHandshake._find_node(_preview_nodes, base)


# A preview file names its code like the canonical manifest does (top-level
# code.digest / code.previous). A node entry's own code_digest overrides it in
# the base class, for signed and preview listings alike (R-124).
func _unsigned_code(_node: Dictionary) -> Dictionary:
	return {"digest": str(_preview_code.get("digest", "")), "previous": str(_preview_code.get("previous", ""))}


func _unsigned_source_label() -> String:
	return "preview:serial-%d" % _preview_serial


func _green_verdict(trust: String) -> String:
	return "verified" if trust == "signed" else "verified-preview"
