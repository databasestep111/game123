extends Resource
class_name CharacterSkinDetailProfile
## Fine skin appearance controls, separate from broad PBR surface response.
## These values are authoring guidance; final detail requires authored texture maps.

@export var skin_tone_description: String = "Natural skin tone with subtle regional variation."
@export var undertone_description: String = "Balanced natural undertone."
@export var freckles_enabled: bool = false
@export_range(0.0, 1.0, 0.01) var freckle_density: float = 0.0
@export var freckle_mask: Texture2D
@export var freckles_distribution_notes: String = "Disabled. Do not add freckle dots, clusters or painted spot overlays."
@export_range(0.0, 1.0, 0.01) var pore_visibility: float = 0.62
@export_range(0.0, 1.0, 0.01) var pore_size_variation: float = 0.42
@export_range(0.0, 1.0, 0.01) var microtexture_strength: float = 0.58
@export_range(0.0, 1.0, 0.01) var pigmentation_variation: float = 0.22
@export_range(0.0, 1.0, 0.01) var redness_variation: float = 0.14
@export_range(0.0, 1.0, 0.01) var under_eye_translucency: float = 0.18
@export_range(0.0, 1.0, 0.01) var subsurface_detail: float = 0.28
@export_multiline var face_zone_notes: String = "Keep forehead, nose, cheeks, chin, eyelids and under-eye areas subtly distinct while maintaining one coherent skin material."
@export_multiline var texture_stack_notes: String = "Separate broad colour variation, medium-scale mottling, fine pores and micro-normal detail. Avoid repeating visible stamps or uniform noise."
@export_multiline var realism_notes: String = "Retain natural skin character and soft tonal variation. Do not airbrush away all detail, but do not invent distinctive marks that are not in the approved character reference."
