extends Resource
class_name RegionDefinition
## Authored metadata for a streamable world region.

@export var region_id: StringName
@export var display_name: String
@export var scene: PackedScene
@export var neighbor_ids: Array[StringName] = []
@export var recommended_level: int = 1

func is_valid_definition() -> bool:
	return not String(region_id).is_empty() and scene != null and recommended_level >= 1
