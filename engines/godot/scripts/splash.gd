class_name Splash
extends Control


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
