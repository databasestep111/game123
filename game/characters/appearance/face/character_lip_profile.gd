extends CharacterFacialFeature
class_name CharacterLipProfile
## Lip-specific vermilion shape, volume, mouth width and texture guidance.

@export_enum("Soft cupid's bow", "Defined cupid's bow", "Rounded bow", "Nearly straight upper lip") var cupid_bow_shape: String = "Soft cupid's bow"
@export_range(0.75, 1.30, 0.01) var mouth_width_ratio: float = 1.0
@export_range(0.45, 1.20, 0.01) var upper_to_lower_lip_height_ratio: float = 0.82
@export_range(0.0, 1.0, 0.01) var upper_lip_fullness: float = 0.52
@export_range(0.0, 1.0, 0.01) var lower_lip_fullness: float = 0.66
@export_range(-8.0, 8.0, 0.1) var mouth_corner_angle_degrees: float = 0.0
@export_range(0.0, 1.0, 0.01) var vermilion_border_definition: float = 0.58
@export_range(0.0, 1.0, 0.01) var philtrum_definition: float = 0.42
@export_range(0.0, 1.0, 0.01) var lip_line_detail: float = 0.7
@export var lip_base_color: Color = Color(0.54, 0.30, 0.31, 1.0)
@export_multiline var mouth_corner_notes: String = "Model the commissures, oral fissure and soft transitions into the surrounding cheek without a permanent smile."
@export_multiline var lip_texture_notes: String = "Use fine vertical lip lines, subtle tonal variation and a restrained moisture highlight; avoid a plastic or wet-look finish."
@export_multiline var neutral_expression_notes: String = "Rest the lips naturally with a relaxed jaw and no forced smile, pout or exaggerated expression."
