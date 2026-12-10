class_name Splash
extends Control


const _HARNESS_SCENE: String = "res://scenes/dev/harness.tscn"
const _HOLD_DURATION: float = 2.0


@onready var _title: Label = $Title
var _hold_timer: Timer = null


func _ready() -> void:
	Log.info(&"omens.splash.ready", {"scene": scene_file_path})
	_run_boot_self_test()
	_setup_harness_hold()


# Boot-time smoke check — runs the meta.self_test capability and logs the result.
# If this ever stops returning PASS at boot, the kernel pipeline is broken. Keep.
func _run_boot_self_test() -> void:
	var ctx = Capabilities.run(&"meta.self_test")
	ctx.finished.connect(_on_self_test_finished)


func _on_self_test_finished(result) -> void:
	Log.info(&"omens.splash.self_test.result", {
		"status": result.status_name(),
		"duration_ms": result.duration_ms(),
	})


# Mobile-friendly harness entry — tap-and-hold the title for 2 seconds. Also
# works via mouse-click-and-hold on desktop (emulate_mouse_from_touch=true is
# Godot's default, so touch and mouse paths unify on InputEventMouseButton).
# F1 remains the keyboard alternate below.
func _setup_harness_hold() -> void:
	_hold_timer = Timer.new()
	_hold_timer.wait_time = _HOLD_DURATION
	_hold_timer.one_shot = true
	_hold_timer.timeout.connect(_enter_harness)
	add_child(_hold_timer)
	_title.mouse_filter = Control.MOUSE_FILTER_STOP
	_title.gui_input.connect(_on_title_gui_input)
	_title.mouse_exited.connect(_on_title_mouse_exited)


func _on_title_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb: InputEventMouseButton = event
		if mb.button_index == MOUSE_BUTTON_LEFT:
			if mb.pressed:
				_hold_timer.start()
				_title.modulate = Color(0.7, 0.7, 0.7)
			else:
				_hold_timer.stop()
				_title.modulate = Color(1.0, 1.0, 1.0)


func _on_title_mouse_exited() -> void:
	# Pointer left the title mid-hold — cancel to avoid "accidentally" opening
	# the harness when the user starts a hold then slides away.
	_hold_timer.stop()
	_title.modulate = Color(1.0, 1.0, 1.0)


func _enter_harness() -> void:
	_title.modulate = Color(1.0, 1.0, 1.0)
	Log.info(&"omens.splash.harness_entry", {"via": "hold"})
	get_tree().change_scene_to_file(_HARNESS_SCENE)


# F1 enters the harness (the kernel BIOS). ESC inside the harness returns here.
# When a second non-splash scene exists, promote this to a global autoload so F1
# works from anywhere, not just splash.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F1:
		# Mark handled BEFORE scene change — change_scene_to_file detaches this node from
		# the tree, so a post-change get_viewport() returns null and crashes.
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file(_HARNESS_SCENE)
