extends Resource
class_name QuestDefinition
## Authored quest metadata; runtime objective progress is stored separately.

@export var quest_id: StringName
@export var title: String
@export_multiline var description: String
@export var prerequisite_quest_ids: Array[StringName] = []
@export var repeatable: bool = false

func is_valid_definition() -> bool:
	return not String(quest_id).is_empty() and not title.strip_edges().is_empty()
