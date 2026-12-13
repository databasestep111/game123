extends Resource
class_name CharacterHairProfile
## Hair design brief for a groom, hair cards or strand-based asset.

@export var style: String = "Natural layered hairstyle."
@export var length: String = "Medium."
@export var parting: String = "Natural part."
@export var hairline: String = "Believable, irregular natural hairline."
@export_enum("Straight", "Soft waves", "Defined waves", "Loose curls", "Tight curls", "Coils") var pattern: String = "Soft waves"
@export_enum("Fine", "Medium", "Coarse") var strand_character: String = "Medium"
@export_range(0.0, 1.0, 0.01) var hair_density: float = 0.78
@export_range(0.0, 1.0, 0.01) var clump_definition: float = 0.62
@export_range(0.0, 1.0, 0.01) var flyaway_amount: float = 0.28
@export_range(0.0, 1.0, 0.01) var root_to_tip_color_variation: float = 0.16
@export var base_color: Color = Color(0.12, 0.08, 0.06, 1.0)
@export var highlight_color: Color = Color(0.2, 0.14, 0.1, 1.0)
@export var lowlight_color: Color = Color(0.08, 0.055, 0.04, 1.0)
@export_range(0.0, 1.0, 0.01) var anisotropic_highlight_strength: float = 0.62
@export_multiline var grooming_notes: String = "Avoid a helmet-like silhouette; use layered volume, strand direction, flyaways and a natural hairline."
@export_multiline var closeup_detail_notes: String = "Silhouette should read well at gameplay distance while retaining strand breakup and believable highlights in close-up."
@export_multiline var scalp_and_root_notes: String = "Blend the hairline into the scalp with natural density falloff, fine baby hairs and no hard cap edge."
@export_multiline var topology_and_lod_notes: String = "Preserve the head silhouette at distance. Use groom cards or strand LODs that do not produce abrupt density changes or visible clump popping."
