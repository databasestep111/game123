extends Resource
class_name CharacterHairProfile
## Hair design brief for a groom, hair cards or strand-based asset.

@export var style: String = "Natural layered hairstyle."
@export var length: String = "Medium."
@export var parting: String = "Natural part."
@export var hairline: String = "Believable, irregular natural hairline."
@export var texture: String = "Individual strand breakup with natural clumping."
@export var base_color: Color = Color(0.12, 0.08, 0.06, 1.0)
@export var highlight_color: Color = Color(0.2, 0.14, 0.1, 1.0)
@export var grooming_notes: String = "Avoid a helmet-like silhouette; use layered volume, strand direction, flyaways and a natural hairline."
@export_multiline var closeup_detail_notes: String = "Silhouette should read well at gameplay distance while retaining strand breakup and believable highlights in close-up."
