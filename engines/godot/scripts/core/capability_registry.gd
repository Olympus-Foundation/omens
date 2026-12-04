class_name CapabilityRegistryService
extends Node


# Autoload: Capabilities.
#
# On boot, scans res://scripts/capabilities/ for .gd files that extend Capability
# and registers each by id(). After boot:
#   Capabilities.all()                 → Array[Capability]
#   Capabilities.get_by_id(id)         → Capability or null
#   Capabilities.by_category()         → Dictionary[StringName, Array[Capability]]
#   Capabilities.run(id, params)       → CapabilityContext (connect to .finished)
#
# Dispatch is deferred one frame so the caller has time to connect to the context's
# finished signal before run_async executes (matters for synchronous capabilities).


const _SCAN_DIR: String = "res://scripts/capabilities/"


var _by_id: Dictionary = {}


func _ready() -> void:
	_scan(_SCAN_DIR)
	Log.info(&"omens.registry.ready", {
		"count": _by_id.size(),
		"scan_dir": _SCAN_DIR,
	})


func all() -> Array:
	return _by_id.values()


func get_by_id(capability_id: StringName) -> Capability:
	return _by_id.get(capability_id) as Capability


func by_category() -> Dictionary:
	var out: Dictionary = {}
	for cap: Capability in _by_id.values():
		var cat: StringName = cap.category()
		if not out.has(cat):
			out[cat] = []
		out[cat].append(cap)
	return out


func count() -> int:
	return _by_id.size()


func run(capability_id: StringName, params: Dictionary = {}) -> CapabilityContext:
	var cap: Capability = get_by_id(capability_id)
	var ctx := CapabilityContext.new(capability_id)
	if cap == null:
		Log.error(&"omens.registry.run.not_found", {"id": capability_id})
		# Defer so the caller can still connect to ctx.finished before fail fires.
		_dispatch_not_found.call_deferred(ctx, capability_id)
		return ctx
	_dispatch.call_deferred(cap, params, ctx)
	return ctx


func _dispatch(cap: Capability, params: Dictionary, ctx: CapabilityContext) -> void:
	cap.run_async(params, ctx)


func _dispatch_not_found(ctx: CapabilityContext, capability_id: StringName) -> void:
	ctx.fail("Capability not found: " + String(capability_id))


func _scan(dir_path: String) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		Log.warn(&"omens.registry.scan.no_dir", {"path": dir_path})
		return
	dir.list_dir_begin()
	var file := dir.get_next()
	var seen: Array = []
	while file != "":
		seen.append(file)
		if not dir.current_is_dir():
			# In the editor + text-mode export: .gd files are present directly.
			# In binary/compressed export: .gd files are compiled and only .gd.remap
			# pointer files remain at the original path. Godot's load() transparently
			# follows the remap when given the .gd path.
			var script_path := ""
			if file.ends_with(".gd"):
				script_path = dir_path + file
			elif file.ends_with(".gd.remap"):
				script_path = dir_path + file.substr(0, file.length() - ".remap".length())
			if script_path != "":
				_try_register_file(script_path)
		file = dir.get_next()
	dir.list_dir_end()
	# Diagnostic — what DirAccess actually enumerated. Lets us debug web vs editor
	# listing behavior without re-deploying another instrumentation commit.
	Log.info(&"omens.registry.scan.files_seen", {"path": dir_path, "files": seen})


func _try_register_file(script_path: String) -> void:
	var script := load(script_path) as GDScript
	if script == null:
		Log.warn(&"omens.registry.scan.load_failed", {"path": script_path})
		return
	var instance = script.new()
	if not instance is Capability:
		# Not a capability — ignored silently. Helper scripts may live here if needed,
		# though convention is to put them in scripts/core/ instead.
		return
	var cap: Capability = instance
	var cap_id := cap.id()
	if cap_id == &"":
		Log.error(&"omens.registry.capability.invalid_id", {"script": script_path})
		return
	if _by_id.has(cap_id):
		Log.error(&"omens.registry.capability.duplicate_id", {
			"id": cap_id,
			"existing_script": _by_id[cap_id].get_script().resource_path,
			"new_script": script_path,
		})
		return
	_by_id[cap_id] = cap
	Log.info(&"omens.registry.capability.registered", {
		"id": cap_id,
		"category": cap.category(),
		"script": script_path,
	})
