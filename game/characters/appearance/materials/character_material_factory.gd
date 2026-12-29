extends RefCounted
class_name CharacterMaterialFactory
## Builds reusable Godot StandardMaterial3D instances from authored surface data.

static func create_skin_material(surface: CharacterSurfaceProfile) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	if surface == null:
		return material

	material.albedo_color = surface.skin_albedo
	material.roughness = surface.skin_roughness
	material.subsurf_scatter_enabled = surface.skin_subsurface_strength > 0.0
	material.subsurf_scatter_strength = surface.skin_subsurface_strength

	if surface.skin_albedo_map != null:
		material.albedo_texture = surface.skin_albedo_map
	if surface.skin_normal_map != null:
		material.normal_enabled = true
		material.normal_texture = surface.skin_normal_map
	if surface.skin_roughness_map != null:
		material.roughness_texture = surface.skin_roughness_map
	return material


static func create_hair_material(hair: CharacterHairProfile, surface: CharacterSurfaceProfile) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	if hair != null:
		material.albedo_color = hair.base_color
	if surface != null:
		material.roughness = surface.hair_roughness
	return material


static func create_cloth_material(
		albedo: Color,
		roughness: float,
		albedo_map: Texture2D = null,
		normal_map: Texture2D = null
) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = albedo
	material.roughness = clampf(roughness, 0.0, 1.0)
	if albedo_map != null:
		material.albedo_texture = albedo_map
	if normal_map != null:
		material.normal_enabled = true
		material.normal_texture = normal_map
	return material
