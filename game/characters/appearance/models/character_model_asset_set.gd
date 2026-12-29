extends Resource
class_name CharacterModelAssetSet
## References imported character geometry. Assign real Blender exports here when ready.

@export var full_character_scene: PackedScene
@export var head_detail_scene: PackedScene
@export var hair_groom_scene: PackedScene
@export var outfit_detail_scene: PackedScene
@export_multiline var asset_status: String = "Appearance profile prepared. No finished 3D mesh, rig or texture set is assigned yet."

func has_renderable_character() -> bool:
	return full_character_scene != null
