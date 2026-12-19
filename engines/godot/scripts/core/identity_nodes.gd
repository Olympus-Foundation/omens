class_name IdentityNodesService
extends Node


# Autoload: IdentityNodes (Constitution §6.1; ADR-015).
#
# Which Olympus-Grid nodes this build knows, which one the person chose, and
# the handshake that proves one. Trust comes only from the root key built into
# this copy of Omens. There is no pin store and no list of trusted endpoints
# of Omens' own.
#
# Trust material, carried in the build under res://trust/:
#   cosmos-logos.root.pem        the root public key
#   cosmos-logos.signed.json     the newest envelope at build time (the floor)
#   cosmos-logos.schema.json     the cosmos-logos schema, pinned to a grid commit
# Any of them missing fails closed: no copy verifies, and the handshake ends
# red manifest-untrusted.
#
# Kept on the device (user://identity_nodes.json): the choice, the custom URL,
# the highest serial verified, and the last verified envelope. Never a key.
#
# Developer builds only (ADR-015 §6): committed presets under
# res://dev_only/presets/, each a preview file. A node a preset lists is
# offered as "<label> · developer preset" and runs as an unsigned preview,
# never as signed. Release export presets leave res://dev_only/ out.


const ROOT_PATH := "res://trust/cosmos-logos.root.pem"
const SHIPPED_PATH := "res://trust/cosmos-logos.signed.json"
const SCHEMA_PATH := "res://trust/cosmos-logos.schema.json"
const STATE_PATH := "user://identity_nodes.json"
const CUSTOM := "Custom URL"
# Present only in developer builds; release presets leave res://dev_only/ out.
const PREVIEW_SCRIPT := "res://dev_only/preview_handshake.gd"
const PRESETS_DIR := "res://dev_only/presets"
const PRESET_SUFFIX := " · developer preset"

# A schema no document can satisfy: used when the build carries none.
const _REFUSE_ALL := {"type": "no-schema-in-this-build"}

var _root_pem: String = ""
var _schema: Dictionary = _REFUSE_ALL
var _shipped: PackedByteArray = PackedByteArray()
var _state: Dictionary = {"choice": "", "custom_url": "", "serial_floor": 0, "cached": ""}
var _http: NodeHttp
# The node that last proved itself in this session, for sign-in. Memory only.
var _verified: Dictionary = {}
# Developer builds only: label -> {endpoint, text}, from res://dev_only/presets/.
var _presets: Dictionary = {}


func _ready() -> void:
	_http = NodeHttp.new()
	add_child(_http)
	if FileAccess.file_exists(ROOT_PATH):
		_root_pem = FileAccess.get_file_as_string(ROOT_PATH)
	if FileAccess.file_exists(SHIPPED_PATH):
		_shipped = FileAccess.get_file_as_bytes(SHIPPED_PATH)
	if FileAccess.file_exists(SCHEMA_PATH):
		var parsed: Variant = NodeTrust.parse_json(FileAccess.get_file_as_string(SCHEMA_PATH))
		if parsed is Dictionary:
			_schema = parsed
	_load_state()
	if has_developer_preview():
		_presets = _load_presets()
	var shipped := _open(_shipped)
	Log.info(&"omens.identity.nodes.ready", {
		"build": "developer" if has_developer_preview() else "release",
		"root": "present" if _root_pem != "" else "absent",
		"root_fingerprint": NodeTrust.fingerprint_from_pem(_root_pem),
		"schema": "present" if _schema != _REFUSE_ALL else "absent",
		"shipped_serial": shipped.get("serial", 0),
		"serial_floor": int(_state.serial_floor),
		"presets": _presets.size(),
	})


# The nodes the newest verified manifest on this device lists, by label, then
# (developer builds only) the developer presets, then the custom URL choice.
# With no verified manifest and no preset only the custom URL is left.
func choices() -> Array[String]:
	var out: Array[String] = []
	for node in _known_nodes():
		out.append(str(node.get("label", node.get("key", ""))))
	var labels: Array = _presets.keys()
	labels.sort()
	for label in labels:
		out.append(str(label))
	out.append(CUSTOM)
	return out


# True when this choice is a developer preset (developer builds only).
func is_preset(choice: String) -> bool:
	return _presets.has(choice)


# True only in a developer build: the preview script is in this build.
func has_developer_preview() -> bool:
	return ResourceLoader.exists(PREVIEW_SCRIPT)


func chosen() -> String:
	return str(_state.choice)


func custom_url() -> String:
	return str(_state.custom_url)


# Runs the handshake against the chosen node (or the custom URL), remembers
# the choice, and raises the serial floor only on a copy that verified fresh.
# preview_text is used only in a developer build, for this one run, and is
# never stored.
func run_handshake(choice: String, url: String, preview_text: String = "") -> Dictionary:
	var base := url
	if choice != CUSTOM:
		base = ""
		for node in _known_nodes():
			if str(node.get("label", node.get("key", ""))) == choice:
				base = str(node.get("endpoint", ""))
	# A developer preset names its node, and its text is the preview for this
	# run unless one was pasted. The signed manifest still decides wherever it
	# lists the endpoint (the handshake asks it first).
	var preset: Dictionary = _presets.get(choice, {})
	if not preset.is_empty():
		base = str(preset.endpoint)
		if preview_text.strip_edges() == "":
			preview_text = str(preset.text)
	_state.choice = choice
	_state.custom_url = url if choice == CUSTOM else _state.custom_url
	var held: Array = []
	if not _shipped.is_empty():
		held.append({"bytes": _shipped, "source": "shipped"})
	if str(_state.cached) != "":
		held.append({"bytes": Marshalls.base64_to_raw(_state.cached), "source": "cached"})
	var handshake: NodeHandshake
	if preview_text.strip_edges() != "" and has_developer_preview():
		handshake = load(PREVIEW_SCRIPT).new(_http.fetch, _sleep, _jitter, preview_text)
		# Developer build: with no custom URL typed, the preview's own first node.
		if base.strip_edges() == "" and choice == CUSTOM:
			base = handshake.first_endpoint()
	else:
		handshake = NodeHandshake.new(_http.fetch, _sleep, _jitter)
	var result: Dictionary = await handshake.run(base, _root_pem, _schema, held, int(_state.serial_floor))
	_verified = {}
	if result.color == "green":
		_verified = {"endpoint": result.endpoint, "auth_path": result.auth_path, "verdict": result.verdict,
			"default_cluster": result.default_cluster}
	if result.source == "node" and result.trust == "signed" and int(result.serial) >= int(_state.serial_floor):
		_state.serial_floor = int(result.serial)
		_state.cached = Marshalls.raw_to_base64(result.envelope)
	_save_state()
	return result


# The node that proved itself last in this session: {endpoint, auth_path,
# verdict, default_cluster}, or {} when none has. Sign-in goes only to such a node.
func verified_node() -> Dictionary:
	return _verified.duplicate()


# The choices one preset file offers: {"<label> · developer preset":
# {endpoint, text}}, one per node whose endpoint is already canonical. Text that
# is not a preview file offers nothing.
static func preset_choices(text: String) -> Dictionary:
	var out := {}
	var parsed: Variant = NodeTrust.parse_json(text)
	if not (parsed is Dictionary and parsed.get("nodes") is Array):
		return out
	for node in parsed.nodes:
		if not node is Dictionary:
			continue
		var endpoint := str(node.get("endpoint", ""))
		if endpoint == "" or NodeTrust.canonical_endpoint(endpoint) != endpoint:
			continue
		out[str(node.get("label", node.get("key", endpoint))) + PRESET_SUFFIX] = {"endpoint": endpoint, "text": text}
	return out


# ─── Internals ───────────────────────────────────────────────────────────────


func _load_presets() -> Dictionary:
	var out := {}
	if not DirAccess.dir_exists_absolute(PRESETS_DIR):
		return out
	for file in DirAccess.get_files_at(PRESETS_DIR):
		if file.get_extension() == "json":
			out.merge(preset_choices(FileAccess.get_file_as_string(PRESETS_DIR.path_join(file))))
	return out


func _known_nodes() -> Array:
	var best: Dictionary = {}
	for bytes in [_shipped, Marshalls.base64_to_raw(str(_state.cached))]:
		var opened := _open(bytes)
		if not opened.is_empty() and (best.is_empty() or opened.serial > best.serial):
			best = opened
	return best.get("manifest", {}).get("nodes", [])


func _open(bytes: PackedByteArray) -> Dictionary:
	if bytes.is_empty() or _root_pem == "":
		return {}
	var opened := NodeTrust.open_envelope(bytes, _root_pem)
	if not opened.ok or not CosmosLogosSchema.is_valid(opened.manifest, _schema):
		return {}
	var serial: Variant = opened.manifest.get("metadata", {}).get("serial")
	if not ((serial is float or serial is int) and float(serial) == floorf(float(serial))):
		return {}
	return {"manifest": opened.manifest, "serial": int(serial)}


func _sleep(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func _jitter() -> float:
	# Network backoff, not security randomness: RngService (Hard Rule 4).
	return Rng.stream(&"net.proof-backoff").randf_range(0.0, 5.0)


func _load_state() -> void:
	if not FileAccess.file_exists(STATE_PATH):
		return
	var parsed: Variant = NodeTrust.parse_json(FileAccess.get_file_as_string(STATE_PATH))
	if parsed is Dictionary:
		for key in _state:
			if parsed.has(key):
				_state[key] = parsed[key]


func _save_state() -> void:
	var file := FileAccess.open(STATE_PATH, FileAccess.WRITE)
	if file == null:
		return
	file.store_string(JSON.stringify(_state))
