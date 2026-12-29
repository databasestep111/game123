extends Resource
class_name CharacterVisualProfile
## Complete appearance-only profile for one character.

@export var content_id: String = ""
@export var display_name: String = ""
@export var pronouns: String = ""
@export_range(18, 100, 1) var adult_age: int = 21
@export var appearance: CharacterAppearance
@export var outfit: CharacterOutfit
@export_multiline var visual_summary: String = ""
@export_multiline var art_direction: String = "Photorealistic human proportions, grounded studio or world lighting, detailed PBR materials, natural skin variation and restrained post-processing."
