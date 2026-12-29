extends RefCounted
class_name CharacterAppearanceApplier
## Applies profile materials to MeshInstance3D nodes tagged with the groups below.
##
## Required mesh groups:
## character_skin, character_hair, character_clothing_upper,
## character_clothing_lower, character_footwear and (optionally)
## character_clothing_outer.

static func apply(root: Node3D, profile: CharacterVisualProfile) -> PackedStringArray:
	var warnings := PackedStringArray()
	if root == null:
		warnings.append("Appearance was not applied: model root is null.")
		return warnings
	if profile == null or profile.appearance == null:
		warnings.append("Appearance was not applied: visual profile or appearance data is missing.")
		return warnings

	var appearance := profile.appearance
	var surface := appearance.surfaces
	if surface == null:
		warnings.append("Appearance has no surface profile.")
		return warnings

	var skin_count := _apply_group(root, "character_skin", CharacterMaterialFactory.create_skin_material(surface))
	var hair_count := _apply_group(root, "character_hair", CharacterMaterialFactory.create_hair_material(appearance.hair, surface))

	if skin_count == 0:
		warnings.append("No MeshInstance3D nodes are tagged character_skin.")
	if hair_count == 0:
		warnings.append("No MeshInstance3D nodes are tagged character_hair.")

	if profile.outfit != null:
		var outfit := profile.outfit
		var upper_material := CharacterMaterialFactory.create_cloth_material(
			outfit.upper_color,
			outfit.upper_fabric_roughness,
			surface.upper_cloth_albedo_map,
			surface.cloth_normal_map
		)
		var lower_material := CharacterMaterialFactory.create_cloth_material(
			outfit.lower_color,
			outfit.lower_fabric_roughness,
			surface.lower_cloth_albedo_map,
			surface.cloth_normal_map
		)
		var footwear_material := CharacterMaterialFactory.create_cloth_material(
			outfit.footwear_color,
			outfit.footwear_roughness
		)
		if _apply_group(root, "character_clothing_upper", upper_material) == 0:
			warnings.append("No MeshInstance3D nodes are tagged character_clothing_upper.")
		if _apply_group(root, "character_clothing_lower", lower_material) == 0:
			warnings.append("No MeshInstance3D nodes are tagged character_clothing_lower.")
		if _apply_group(root, "character_footwear", footwear_material) == 0:
			warnings.append("No MeshInstance3D nodes are tagged character_footwear.")
		if outfit.outer_layer.strip_edges().to_lower() != "none" and outfit.outer_layer.strip_edges() != "":
			if _apply_group(root, "character_clothing_outer", upper_material) == 0:
				warnings.append("An outer layer is described but no character_clothing_outer mesh group exists.")

	return warnings


static func _apply_group(root: Node, group_name: String, material: Material) -> int:
	var applied := 0
	var candidates := root.find_children("*", "MeshInstance3D", true, false)
	for candidate in candidates:
		if candidate.is_in_group(group_name):
			var mesh_instance := candidate as MeshInstance3D
			mesh_instance.material_override = material
			applied += 1
	return applied
