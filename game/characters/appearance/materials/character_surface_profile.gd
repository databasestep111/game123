extends Resource
class_name CharacterSurfaceProfile
## PBR surface settings and optional texture maps for one character.

@export var skin_albedo: Color = Color(0.65, 0.48, 0.38, 1.0)
@export_range(0.0, 1.0, 0.01) var skin_roughness: float = 0.82
@export_range(0.0, 1.0, 0.01) var skin_subsurface_strength: float = 0.18
@export var eye_color: Color = Color(0.2, 0.16, 0.1, 1.0)
@export var lip_color: Color = Color(0.45, 0.23, 0.22, 1.0)

@export_range(0.0, 1.0, 0.01) var hair_roughness: float = 0.48
@export_range(0.0, 1.0, 0.01) var upper_cloth_roughness: float = 0.84
@export_range(0.0, 1.0, 0.01) var lower_cloth_roughness: float = 0.88

@export var skin_albedo_map: Texture2D
@export var skin_normal_map: Texture2D
@export var skin_roughness_map: Texture2D
@export var upper_cloth_albedo_map: Texture2D
@export var lower_cloth_albedo_map: Texture2D
@export var cloth_normal_map: Texture2D

@export_multiline var skin_detail_notes: String = "Use layered albedo variation, fine pore detail, subtle roughness breakup and restrained subsurface scattering. Texture detail must remain natural at normal camera distance."
@export_multiline var eye_material_notes: String = "Use a separate iris, pupil, corneal highlight and wetline treatment in the eye asset."
@export_multiline var hair_material_notes: String = "Use directional highlights and strand-aware shading in the final groom."
