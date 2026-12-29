extends Node
## Versioned JSON save service. Gameplay modules provide serializable dictionaries.

const SAVE_DIRECTORY: String = "user://saves"
const SAVE_VERSION: int = 1

func save_profile(profile_id: String, payload: Dictionary) -> Error:
	if profile_id.is_empty() or profile_id.contains("/") or profile_id.contains(".."):
		return ERR_INVALID_PARAMETER
	var directory_error := DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(SAVE_DIRECTORY))
	if directory_error != OK:
		return directory_error
	var document := {
		"schema_version": SAVE_VERSION,
		"profile_id": profile_id,
		"saved_at_unix": int(Time.get_unix_time_from_system()),
		"payload": payload
	}
	var target_path := "%s/%s.json" % [SAVE_DIRECTORY, profile_id]
	var temporary_path := target_path + ".tmp"
	var file := FileAccess.open(temporary_path, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify(document, "\t"))
	file.flush()
	file.close()
	var absolute_target := ProjectSettings.globalize_path(target_path)
	var absolute_temporary := ProjectSettings.globalize_path(temporary_path)
	if FileAccess.file_exists(target_path):
		var remove_error := DirAccess.remove_absolute(absolute_target)
		if remove_error != OK:
			DirAccess.remove_absolute(absolute_temporary)
			return remove_error
	return DirAccess.rename_absolute(absolute_temporary, absolute_target)

func load_profile(profile_id: String) -> Dictionary:
	if profile_id.is_empty() or profile_id.contains("/") or profile_id.contains(".."):
		return {}
	var path := "%s/%s.json" % [SAVE_DIRECTORY, profile_id]
	if not FileAccess.file_exists(path):
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("SaveManager: unable to open save: %s" % path)
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not parsed is Dictionary:
		push_error("SaveManager: save document is invalid: %s" % path)
		return {}
	var document: Dictionary = parsed
	if int(document.get("schema_version", -1)) != SAVE_VERSION:
		push_error("SaveManager: unsupported save schema version.")
		return {}
	var payload: Variant = document.get("payload", {})
	return payload if payload is Dictionary else {}
