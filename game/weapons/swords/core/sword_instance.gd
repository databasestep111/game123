extends RefCounted
class_name SwordInstance
## Mutable state for one sword owned by an entity.

var instance_id: String
var definition_id: StringName
var owner_id: String
var current_durability: float = 100.0
var awakening_stage: int = 0
var unlocked_form_ids: Array[StringName] = []

func to_save_data() -> Dictionary:
	return {
		"instance_id": instance_id,
		"definition_id": String(definition_id),
		"owner_id": owner_id,
		"current_durability": current_durability,
		"awakening_stage": awakening_stage,
		"unlocked_form_ids": unlocked_form_ids
	}
