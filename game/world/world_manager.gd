extends Node
## Coordinates region lifecycle. Streaming policy will be implemented with world scenes.

signal region_requested(region_id: StringName)
signal region_definition_registered(region_id: StringName)

var _regions: Dictionary = {}

func register_region(definition: RegionDefinition) -> Error:
	if definition == null or not definition.is_valid_definition():
		return ERR_INVALID_DATA
	var key := String(definition.region_id)
	if _regions.has(key):
		return ERR_ALREADY_EXISTS
	_regions[key] = definition
	region_definition_registered.emit(definition.region_id)
	return OK

func request_region(region_id: StringName) -> Error:
	if not _regions.has(String(region_id)):
		return ERR_DOES_NOT_EXIST
	region_requested.emit(region_id)
	return OK
