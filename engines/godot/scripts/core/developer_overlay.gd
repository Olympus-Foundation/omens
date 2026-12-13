class_name DeveloperOverlay
extends CanvasLayer


const _MAX_LINES: int = 60
const _BG_COLOR := Color(0.0, 0.0, 0.0, 0.72)
const _PANEL_HEIGHT_RATIO: float = 0.35


var _panel: Panel
var _text: RichTextLabel


func _ready() -> void:
	layer = 128
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_ui()
	visible = false
	Log.log_entry_appended.connect(_on_log_entry_appended)
	Log.cleared.connect(func() -> void: _text.clear())
	for entry in Log.recent(_MAX_LINES):
		_append_line(_format_entry(entry))
	Log.info(&"omens.overlay.ready", {
		"max_lines": _MAX_LINES,
		"toggle_key": "backtick",
		"visible_on_boot": visible,
	})


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_QUOTELEFT:
		_toggle()
		get_viewport().set_input_as_handled()


func _toggle() -> void:
	# Deliberately NOT emitting a log event here. Dev tools observe the system
	# silently — they do not narrate their own state back into the channel they
	# display. The toggle is a UI nicety for the developer; the log is for
	# load-bearing system events. See CLAUDE.md § "The log is for the system,
	# not for the tools that observe it."
	visible = not visible


func _on_log_entry_appended(entry) -> void:
	_append_line(_format_entry(entry))


func _append_line(line: String) -> void:
	_text.append_text(line + "\n")


func _format_entry(entry) -> String:
	var level_color := _level_color(entry.level)
	var props_str := ""
	for key in entry.props:
		props_str += " " + String(key) + "=" + str(entry.props[key])
	return "[color=%s]%s[/color] [color=#888888]%s[/color]%s" % [
		level_color, entry.level_name(), entry.category, props_str
	]


func _level_color(level: int) -> String:
	match level:
		LogService.Level.DEBUG: return "#888888"
		LogService.Level.INFO: return "#88ccff"
		LogService.Level.WARN: return "#ffaa44"
		LogService.Level.ERROR: return "#ff6666"
	return "#ffffff"


func _build_ui() -> void:
	_panel = Panel.new()
	_panel.anchor_left = 0.0
	_panel.anchor_top = 1.0 - _PANEL_HEIGHT_RATIO
	_panel.anchor_right = 1.0
	_panel.anchor_bottom = 1.0
	_panel.offset_left = 0
	_panel.offset_top = 0
	_panel.offset_right = 0
	_panel.offset_bottom = 0
	_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var style := StyleBoxFlat.new()
	style.bg_color = _BG_COLOR
	_panel.add_theme_stylebox_override("panel", style)
	add_child(_panel)

	_text = RichTextLabel.new()
	_text.bbcode_enabled = true
	_text.scroll_following = true
	_text.fit_content = false
	_text.anchor_left = 0.0
	_text.anchor_top = 0.0
	_text.anchor_right = 1.0
	_text.anchor_bottom = 1.0
	_text.offset_left = 10
	_text.offset_top = 10
	_text.offset_right = -10
	_text.offset_bottom = -10
	_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_text.add_theme_font_size_override("normal_font_size", 13)
	_panel.add_child(_text)
