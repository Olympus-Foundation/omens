class_name LogExport
extends RefCounted


# Gets Log.export_text() off the device, the way each platform allows:
#   copy() : the system clipboard (desktop, web, iOS, Android)
#   save() : web        a browser download
#            desktop    the Downloads folder (user://exports/ when there is none)
#            iOS/Android user://exports/ inside the app's own storage
# Returns where it went, for the caller to show. Never logs: exporting is a
# dev tool's act (CLAUDE.md, "The log is for the system").


const FILE_PREFIX := "omens-log-"


static func copy(text: String) -> String:
	DisplayServer.clipboard_set(text)
	return "clipboard"


static func save(text: String) -> String:
	var name := FILE_PREFIX + Time.get_datetime_string_from_system(true).replace(":", "").replace("-", "") + ".txt"
	if OS.has_feature("web"):
		JavaScriptBridge.download_buffer(text.to_utf8_buffer(), name, "text/plain")
		return "download: " + name
	var folder := ""
	if OS.has_feature("pc"):
		folder = OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)
	if folder == "" or not DirAccess.dir_exists_absolute(folder):
		folder = ProjectSettings.globalize_path("user://exports")
		DirAccess.make_dir_recursive_absolute(folder)
	var path := folder.path_join(name)
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return "not saved: " + error_string(FileAccess.get_open_error())
	file.store_string(text)
	file.close()
	return path
