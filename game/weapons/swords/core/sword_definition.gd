extends Resource
class_name SwordDefinition
## Immutable authored definition. Individual owned swords use separate runtime state.

@export var content_id: StringName
@export var display_name: String = "Unnamed Sword"
@export_multiline var description: String
@export_enum("Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical", "S-tier", "S+-tier", "Divine", "Celestial", "Worldbreaker", "Masamuse") var tier: int = 0
@export var base_damage: float = 10.0
@export var attack_speed: float = 1.0
@export var icon: Texture2D
@export var world_scene: PackedScene

func is_valid_definition() -> bool:
	return not String(content_id).is_empty() and base_damage >= 0.0 and attack_speed > 0.0
