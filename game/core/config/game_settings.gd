extends RefCounted
class_name GameSettings
## Central defaults and validation for user-facing settings.

const DEFAULTS: Dictionary = {
	"master_volume": 1.0,
	"music_volume": 0.8,
	"sfx_volume": 1.0,
	"mouse_sensitivity": 1.0,
	"invert_y_axis": false
}

static func normalized_volume(value: float) -> float:
	return clampf(value, 0.0, 1.0)

static func normalized_sensitivity(value: float) -> float:
	return clampf(value, 0.05, 5.0)
