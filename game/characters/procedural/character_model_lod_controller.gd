extends Node
class_name CharacterModelLodController
## Distance-based visibility controller for expensive decorative detail groups.
## The main silhouette remains visible; only micro-detail is hidden at distance.
## This is intentionally conservative for Android/mobile rendering.

@export var target_root: Node3D
@export_range(1.0,100.0,0.5) var medium_detail_distance: float = 12.0
@export_range(1.0,200.0,0.5) var low_detail_distance: float = 24.0
@export_range(0.05,2.0,0.05) var update_interval: float = 0.25

var _elapsed: float = 0.0
var _last_level: int = -1


func _process(delta: float) -> void:
	if target_root == null or not is_instance_valid(target_root):
		return
	_elapsed += delta
	if _elapsed < update_interval:
		return
	_elapsed = 0.0
	var camera := get_viewport().get_camera_3d()
	if camera == null:
		return
	var distance := camera.global_position.distance_to(target_root.global_position)
	var level := 0
	if distance >= low_detail_distance:
		level = 2
	elif distance >= medium_detail_distance:
		level = 1
	if level == _last_level:
		return
	_last_level = level
	_apply_level(level)


func _apply_level(level: int) -> void:
	_set_group_visible("character_face_detail", level < 2)
	_set_group_visible("character_hair_detail", level == 0)
	_set_group_visible("character_garment_detail", level == 0)
	_set_group_visible("character_skin_detail", level == 0)


func _set_group_visible(group_name: String, should_be_visible: bool) -> void:
	var meshes := target_root.find_children("*","MeshInstance3D",true,false)
	for item in meshes:
		var mesh := item as MeshInstance3D
		if mesh.is_in_group(group_name):
			mesh.visible = should_be_visible


func force_refresh() -> void:
	_last_level = -1
	_elapsed = update_interval
