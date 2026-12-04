class_name Splash
extends Control


const _HARNESS_SCENE: String = "res://scenes/dev/harness.tscn"


func _ready() -> void:
	Log.info(&"omens.splash.ready", {"scene": scene_file_path})
	_run_boot_self_test()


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


# F1 enters the harness (the kernel BIOS). ESC inside the harness returns here.
# When a second non-splash scene exists, promote this to a global autoload so F1
# works from anywhere, not just splash.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F1:
		# Mark handled BEFORE scene change — change_scene_to_file detaches this node from
		# the tree, so a post-change get_viewport() returns null and crashes.
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file(_HARNESS_SCENE)
