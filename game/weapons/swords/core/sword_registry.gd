extends Node
## Runtime lookup for validated SwordDefinition resources.

var _definitions: Dictionary = {}

func register_definition(definition: SwordDefinition) -> Error:
	if definition == null or not definition.is_valid_definition():
		return ERR_INVALID_DATA
	var key := String(definition.content_id)
	if _definitions.has(key):
		push_warning("SwordRegistry: duplicate sword ID '%s'." % key)
		return ERR_ALREADY_EXISTS
	_definitions[key] = definition
	return OK

func get_definition(content_id: StringName) -> SwordDefinition:
	return _definitions.get(String(content_id)) as SwordDefinition

func get_all_ids() -> PackedStringArray:
	var ids := PackedStringArray()
	for key in _definitions.keys():
		ids.append(String(key))
	ids.sort()
	return ids
