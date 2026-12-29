extends Resource
class_name ItemDefinition
## Shared item data. Quantity, durability and ownership belong to item instances.

@export var content_id: StringName
@export var display_name: String
@export_multiline var description: String
@export var icon: Texture2D
@export var max_stack_size: int = 1
@export var base_value: int = 0

func is_valid_definition() -> bool:
	return not String(content_id).is_empty() and max_stack_size >= 1 and base_value >= 0
