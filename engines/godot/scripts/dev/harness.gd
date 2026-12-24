class_name Harness
extends Control


# The Omens Kernel Harness — BIOS-style setup/test interface for capability
# browsing, parameter entry, run dispatch, result inspection, log streaming.
#
# Three panes, left-to-right:
#   LEFT   — tree of capabilities, grouped by category
#   MIDDLE — selected capability detail + Run button + last-result pane
#   RIGHT  — live-streaming log (filterable later)
#
# Navigation:
#   F1  from any scene → enter harness (wired in splash.gd today;
#                        promote to global autoload once a 2nd non-splash scene exists)
#   ESC inside harness → return to splash


const _SPLASH_SCENE: String = "res://scenes/splash.tscn"

const _COLOR_BG := Color(0.07, 0.07, 0.10, 1.0)
const _COLOR_PANEL := Color(0.10, 0.10, 0.14, 1.0)
const _COLOR_PASS := "#88dd88"
const _COLOR_FAIL := "#ff6666"
const _COLOR_PARTIAL := "#ffaa44"
const _COLOR_UNKNOWN := "#aaaaaa"

const _LEVEL_COLORS := {
	LogService.Level.DEBUG: "#888888",
	LogService.Level.INFO: "#88ccff",
	LogService.Level.WARN: "#ffaa44",
	LogService.Level.ERROR: "#ff6666",
}


var _tree: Tree
var _cap_title: Label
var _cap_category: Label
var _cap_description: Label
var _param_box: VBoxContainer
var _run_button: Button
var _result_pane: RichTextLabel
var _log_view: RichTextLabel
var _log_note: Label

var _selected_capability: Capability = null
var _tree_items_by_id: Dictionary = {}  # StringName → TreeItem
var _param_fields: Array[Dictionary] = []  # [{descriptor, control}] for the selected capability


func _ready() -> void:
	_build_ui()
	_populate_tree()
	Log.log_entry_appended.connect(_on_log_entry_appended)
	Log.cleared.connect(_on_log_cleared)
	for entry in Log.recent(100):
		_append_log_entry(entry)
	Log.info(&"omens.harness.ready", {
		"capability_count": Capabilities.count(),
	})


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			# Mark handled BEFORE scene change — change_scene_to_file detaches this node
			# from the tree, so a post-change get_viewport() returns null and crashes.
			# Same bug symmetric with splash.gd — one rule, two callsites.
			get_viewport().set_input_as_handled()
			_go_back()


func _go_back() -> void:
	get_tree().change_scene_to_file(_SPLASH_SCENE)


# ─── UI construction ─────────────────────────────────────────────────────────


func _build_ui() -> void:
	# Full-screen background
	var bg := ColorRect.new()
	bg.color = _COLOR_BG
	bg.anchor_right = 1.0
	bg.anchor_bottom = 1.0
	add_child(bg)

	var root := VBoxContainer.new()
	root.anchor_right = 1.0
	root.anchor_bottom = 1.0
	root.add_theme_constant_override("separation", 0)
	add_child(root)

	_build_top_bar(root)
	_build_body(root)


func _build_top_bar(parent: VBoxContainer) -> void:
	var top := PanelContainer.new()
	top.custom_minimum_size = Vector2(0, 36)
	var style := StyleBoxFlat.new()
	style.bg_color = _COLOR_PANEL
	top.add_theme_stylebox_override("panel", style)
	parent.add_child(top)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	top.add_child(row)

	var title := Label.new()
	title.text = "  Ω  Omens Harness"
	title.add_theme_color_override("font_color", Color(0.91, 0.83, 0.64))
	row.add_child(title)

	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(spacer)

	var build_label := Label.new()
	build_label.text = "build: %s" % BuildInfo.display()
	build_label.add_theme_color_override("font_color", Color(0.60, 0.60, 0.65))
	row.add_child(build_label)

	var sep := Label.new()
	sep.text = "  ·  "
	sep.add_theme_color_override("font_color", Color(0.35, 0.35, 0.40))
	row.add_child(sep)

	var count_label := Label.new()
	count_label.text = "capabilities: %d  " % Capabilities.count()
	count_label.add_theme_color_override("font_color", Color(0.65, 0.65, 0.70))
	row.add_child(count_label)

	var back := Button.new()
	back.text = "← Back  [ESC]"
	back.pressed.connect(_go_back)
	row.add_child(back)


func _build_body(parent: VBoxContainer) -> void:
	var body := HSplitContainer.new()
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.split_offset = 240
	parent.add_child(body)

	_build_left_pane(body)

	var right_split := HSplitContainer.new()
	right_split.split_offset = -360
	body.add_child(right_split)

	_build_detail_pane(right_split)
	_build_log_pane(right_split)


func _build_left_pane(parent: HSplitContainer) -> void:
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 4)
	parent.add_child(vbox)

	var label := Label.new()
	label.text = "  CAPABILITIES"
	label.add_theme_color_override("font_color", Color(0.65, 0.65, 0.70))
	vbox.add_child(label)

	_tree = Tree.new()
	_tree.hide_root = true
	_tree.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_tree.item_selected.connect(_on_tree_item_selected)
	vbox.add_child(_tree)


func _build_detail_pane(parent: HSplitContainer) -> void:
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_top", 8)
	margin.add_theme_constant_override("margin_bottom", 8)
	margin.add_child(vbox)
	parent.add_child(margin)

	_cap_title = Label.new()
	_cap_title.text = "(select a capability)"
	_cap_title.add_theme_font_size_override("font_size", 18)
	_cap_title.add_theme_color_override("font_color", Color(0.91, 0.83, 0.64))
	vbox.add_child(_cap_title)

	_cap_category = Label.new()
	_cap_category.text = ""
	_cap_category.add_theme_color_override("font_color", Color(0.60, 0.60, 0.65))
	vbox.add_child(_cap_category)

	_cap_description = Label.new()
	_cap_description.text = ""
	_cap_description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(_cap_description)

	_param_box = VBoxContainer.new()
	_param_box.add_theme_constant_override("separation", 4)
	vbox.add_child(_param_box)

	var spacer1 := Control.new()
	spacer1.custom_minimum_size = Vector2(0, 8)
	vbox.add_child(spacer1)

	_run_button = Button.new()
	_run_button.text = "▶  Run"
	_run_button.disabled = true
	_run_button.pressed.connect(_on_run_pressed)
	vbox.add_child(_run_button)

	var result_label := Label.new()
	result_label.text = "LAST RESULT"
	result_label.add_theme_color_override("font_color", Color(0.65, 0.65, 0.70))
	vbox.add_child(result_label)

	_result_pane = RichTextLabel.new()
	_result_pane.bbcode_enabled = true
	_result_pane.fit_content = false
	_result_pane.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_result_pane.text = "[color=#888]— no run yet —[/color]"
	vbox.add_child(_result_pane)


func _build_log_pane(parent: HSplitContainer) -> void:
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 4)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 8)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_top", 8)
	margin.add_theme_constant_override("margin_bottom", 8)
	margin.add_child(vbox)
	parent.add_child(margin)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 6)
	vbox.add_child(header)
	var label := Label.new()
	label.text = "LOG STREAM"
	label.add_theme_color_override("font_color", Color(0.65, 0.65, 0.70))
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(label)
	for spec in [["Clear", _on_log_clear_pressed], ["Copy", _on_log_copy_pressed], ["Save", _on_log_save_pressed]]:
		var button := Button.new()
		button.text = spec[0]
		button.pressed.connect(spec[1])
		header.add_child(button)

	# Where a copy or save went. UI state only: never logged.
	_log_note = Label.new()
	_log_note.add_theme_color_override("font_color", Color(0.65, 0.65, 0.70))
	_log_note.add_theme_font_size_override("font_size", 11)
	_log_note.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	vbox.add_child(_log_note)

	_log_view = RichTextLabel.new()
	_log_view.bbcode_enabled = true
	_log_view.scroll_following = true
	_log_view.fit_content = false
	_log_view.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_log_view.add_theme_font_size_override("normal_font_size", 12)
	vbox.add_child(_log_view)


# ─── Tree population ─────────────────────────────────────────────────────────


func _populate_tree() -> void:
	var root := _tree.create_item()
	var categories := Capabilities.by_category()
	var sorted_cat_names: Array = categories.keys()
	sorted_cat_names.sort()
	for cat_name in sorted_cat_names:
		var cat_item := _tree.create_item(root)
		cat_item.set_text(0, String(cat_name))
		cat_item.set_selectable(0, false)
		cat_item.set_custom_color(0, Color(0.60, 0.60, 0.65))
		var caps: Array = categories[cat_name]
		caps.sort_custom(func(a, b): return String(a.id()) < String(b.id()))
		for cap: Capability in caps:
			var cap_item := _tree.create_item(cat_item)
			cap_item.set_text(0, "  " + cap.display_name())
			cap_item.set_metadata(0, cap.id())
			_tree_items_by_id[cap.id()] = cap_item


func _on_tree_item_selected() -> void:
	var item := _tree.get_selected()
	if item == null:
		return
	var cap_id: StringName = item.get_metadata(0)
	if cap_id == &"":
		return
	_selected_capability = Capabilities.get_by_id(cap_id)
	if _selected_capability == null:
		return
	_cap_title.text = _selected_capability.display_name()
	_cap_category.text = "id: %s  ·  category: %s" % [
		String(_selected_capability.id()),
		String(_selected_capability.category()),
	]
	_cap_description.text = _selected_capability.description()
	_build_param_form(_selected_capability.parameter_schema())
	_update_run_enabled()
	_result_pane.text = "[color=#888]— no run yet this session —[/color]"


# ─── Parameter form ──────────────────────────────────────────────────────────
#
# Built from parameter_schema(); see scripts/core/capability.gd for the
# descriptor keys. Form state is UI state: it is never logged.


func _build_param_form(schema: Array[Dictionary]) -> void:
	for child in _param_box.get_children():
		child.queue_free()
	_param_fields.clear()
	for descriptor: Dictionary in schema:
		var label := Label.new()
		label.text = String(descriptor.get("name", &""))
		if descriptor.get("required", false):
			label.text += " *"
		label.tooltip_text = str(descriptor.get("hint", ""))
		label.add_theme_color_override("font_color", Color(0.65, 0.65, 0.70))
		_param_box.add_child(label)
		var control := _make_param_control(descriptor)
		control.tooltip_text = label.tooltip_text
		_param_box.add_child(control)
		_param_fields.append({"descriptor": descriptor, "control": control})


func _make_param_control(descriptor: Dictionary) -> Control:
	var type: int = descriptor.get("type", TYPE_STRING)
	var default: Variant = descriptor.get("default", null)
	var choices: Array = descriptor.get("choices", [])
	if not choices.is_empty():
		var option := OptionButton.new()
		for choice in choices:
			option.add_item(str(choice))
		var index := choices.find(default)
		option.selected = index if index >= 0 else 0
		option.item_selected.connect(func(_i: int) -> void: _update_run_enabled())
		return option
	match type:
		TYPE_BOOL:
			var check := CheckBox.new()
			check.button_pressed = bool(default) if default != null else false
			return check
		TYPE_INT, TYPE_FLOAT:
			var spin := SpinBox.new()
			spin.allow_greater = true
			spin.allow_lesser = true
			spin.step = 1.0 if type == TYPE_INT else 0.01
			spin.value = float(default) if default != null else 0.0
			return spin
		_:
			if descriptor.get("multiline", false):
				var box := TextEdit.new()
				box.custom_minimum_size = Vector2(0, 96)
				box.text = str(default) if default != null else ""
				box.text_changed.connect(_update_run_enabled)
				return box
			var line := LineEdit.new()
			line.text = str(default) if default != null else ""
			line.text_changed.connect(func(_t: String) -> void: _update_run_enabled())
			return line


func _param_value(field: Dictionary) -> Variant:
	var descriptor: Dictionary = field.descriptor
	var control: Control = field.control
	var type: int = descriptor.get("type", TYPE_STRING)
	if control is OptionButton:
		return descriptor.get("choices", [])[control.selected]
	if control is CheckBox:
		return control.button_pressed
	if control is SpinBox:
		return int(control.value) if type == TYPE_INT else control.value
	if control is TextEdit or control is LineEdit:
		var text: String = control.text
		if type == TYPE_ARRAY:
			var items: Array = []
			for part in text.split(",", false):
				items.append(part.strip_edges())
			return items
		return text
	return null


func _collect_params() -> Dictionary:
	var params: Dictionary = {}
	for field: Dictionary in _param_fields:
		params[StringName(field.descriptor.get("name", &""))] = _param_value(field)
	return params


func _update_run_enabled() -> void:
	if _selected_capability == null:
		_run_button.disabled = true
		return
	for field: Dictionary in _param_fields:
		if not field.descriptor.get("required", false):
			continue
		var value: Variant = _param_value(field)
		if value is String and value.strip_edges() == "":
			_run_button.disabled = true
			return
	_run_button.disabled = false


# ─── Run ─────────────────────────────────────────────────────────────────────


func _on_run_pressed() -> void:
	if _selected_capability == null:
		return
	_run_button.disabled = true
	_result_pane.text = "[color=#aaa]running...[/color]"
	var ctx = Capabilities.run(_selected_capability.id(), _collect_params())
	ctx.finished.connect(_on_capability_finished)


# A result value is shown as written, never read as markup: a Cluster's answer
# (a tool result, a model's reply) may carry BBCode brackets.
static func _plain(text: String) -> String:
	return text.replace("[", "[lb]")


func _on_capability_finished(result) -> void:
	_update_run_enabled()
	var status_color: String = _status_color(result.status)
	var data_str := ""
	if not result.data.is_empty():
		var parts := PackedStringArray()
		for key in result.data:
			parts.append("  %s: %s" % [String(key), _plain(str(result.data[key]))])
		data_str = "\n" + "\n".join(parts)
	var error_str := ""
	if result.error != "":
		error_str = "\nerror: " + _plain(result.error)
	_result_pane.text = "[color=%s][b]%s[/b][/color]  (%d ms)%s%s" % [
		status_color,
		result.status_name(),
		result.duration_ms(),
		data_str,
		error_str,
	]


func _status_color(status: int) -> String:
	match status:
		CapabilityResult.Status.PASS: return _COLOR_PASS
		CapabilityResult.Status.FAIL: return _COLOR_FAIL
		CapabilityResult.Status.PARTIAL: return _COLOR_PARTIAL
	return _COLOR_UNKNOWN


# ─── Log stream ──────────────────────────────────────────────────────────────


func _on_log_entry_appended(entry) -> void:
	_append_log_entry(entry)


# Clear, Copy and Save act on Log's in-memory ring, never on the log file, and
# log nothing themselves (CLAUDE.md, "The log is for the system").


func _on_log_clear_pressed() -> void:
	Log.clear()
	_log_note.text = ""


func _on_log_cleared() -> void:
	_log_view.clear()


func _on_log_copy_pressed() -> void:
	LogExport.copy(Log.export_text())
	_log_note.text = "Copied to the clipboard"


func _on_log_save_pressed() -> void:
	_log_note.text = "Saved: " + LogExport.save(Log.export_text())


func _append_log_entry(entry) -> void:
	var level_color: String = _LEVEL_COLORS.get(entry.level, "#ffffff")
	var props_str := ""
	for key in entry.props:
		props_str += " %s=%s" % [String(key), str(entry.props[key])]
	var line := "[color=%s]%s[/color] [color=#888]%s[/color]%s" % [
		level_color, entry.level_name(), String(entry.category), props_str
	]
	_log_view.append_text(line + "\n")
