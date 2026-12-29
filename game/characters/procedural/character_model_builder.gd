extends Node3D
class_name CharacterModelBuilder

const ImprovedFaceBuilder = preload("res://ai_workspace/gemini_submissions/character_procedural_face_improved.gd")
## Runtime assembly point for the first procedural Luna and Kai model previews.
## The generated scene contains real MeshInstance3D geometry, organised into
## replaceable body, face, hair and outfit branches.

@export var profile: CharacterVisualProfile
@export_enum("luna", "kai") var character_key: String = "luna"
@export var build_on_ready: bool = true
@export var enable_mobile_lod: bool = true

var generated_root: Node3D


func _ready() -> void:
	if build_on_ready:
		rebuild_model()


func rebuild_model() -> void:
	_clear_generated()
	if profile == null:
		push_warning("CharacterModelBuilder: no CharacterVisualProfile assigned for " + character_key)
		return
	if profile.appearance == null:
		push_warning("CharacterModelBuilder: appearance resource missing for " + profile.display_name)
		return

	var appearance := profile.appearance
	var height_m := 1.70
	if appearance.body != null:
		height_m = appearance.body.height_m
	var masculine := character_key.to_lower() == "kai" or profile.content_id == "character.kai"

	var surfaces := appearance.surfaces
	var skin_color := Color(0.60, 0.43, 0.33)
	var eye_color := Color(0.25, 0.18, 0.12)
	var lip_color := Color(0.48, 0.27, 0.25)
	var skin_roughness := 0.83
	if surfaces != null:
		skin_color = surfaces.skin_albedo
		eye_color = surfaces.eye_color
		lip_color = surfaces.lip_color
		skin_roughness = surfaces.skin_roughness

	var brow_color := Color(0.16, 0.10, 0.065)
	if appearance.hair != null:
		brow_color = appearance.hair.base_color

	var skin_material := CharacterProceduralGeometry.make_material(skin_color, skin_roughness)
	var generated := Node3D.new()
	generated.name = "GeneratedCharacterGeometry"
	add_child(generated)
	generated_root = generated
	generated.add_to_group("generated_character_geometry")

	var body_root := _make_branch(generated, "Body_Geometry")
	var face_root := _make_branch(generated, "Face_Geometry")
	var hair_root := _make_branch(generated, "Hair_Geometry")
	var outfit_root := _make_branch(generated, "Outfit_Geometry")
	var anchors_root := _make_branch(generated, "Attachment_Points")

	CharacterProceduralBody.build(body_root, height_m, masculine, skin_material)
	ImprovedFaceBuilder.build_from_visual_profile(face_root, profile, height_m)
	CharacterProceduralHair.build(hair_root, height_m, masculine, appearance.hair)
	CharacterProceduralOutfit.build(outfit_root, height_m, masculine, profile.outfit)
	_build_attachment_points(anchors_root, height_m)
	if enable_mobile_lod:
		var lod := CharacterModelLodController.new()
		lod.name = "MobileDetailLod"
		lod.target_root = generated
		generated.add_child(lod)


func get_character_height_m() -> float:
	if profile == null or profile.appearance == null or profile.appearance.body == null:
		return 0.0
	return profile.appearance.body.height_m


func get_generated_mesh_count() -> int:
	if generated_root == null:
		return 0
	return generated_root.find_children("*", "MeshInstance3D", true, false).size()


func _make_branch(parent: Node3D, branch_name: String) -> Node3D:
	var branch := Node3D.new()
	branch.name = branch_name
	parent.add_child(branch)
	return branch


func _build_attachment_points(parent: Node3D, h: float) -> void:
	CharacterProceduralGeometry.add_anchor(parent, "Head_Attachment", Vector3(0.0, h * 0.91, 0.0))
	CharacterProceduralGeometry.add_anchor(parent, "Chest_Attachment", Vector3(0.0, h * 0.70, 0.0))
	CharacterProceduralGeometry.add_anchor(parent, "Left_Hand_Attachment", Vector3(-0.27, h * 0.46, 0.0))
	CharacterProceduralGeometry.add_anchor(parent, "Right_Hand_Attachment", Vector3(0.27, h * 0.46, 0.0))
	CharacterProceduralGeometry.add_anchor(parent, "Left_Foot_Attachment", Vector3(-0.084, h * 0.035, -0.045))
	CharacterProceduralGeometry.add_anchor(parent, "Right_Foot_Attachment", Vector3(0.084, h * 0.035, -0.045))


func _clear_generated() -> void:
	if is_instance_valid(generated_root):
		remove_child(generated_root)
		generated_root.queue_free()
		generated_root = null
