extends Resource
class_name CharacterVisualProfile
## Complete appearance profile for one character. No movement, combat or gameplay state belongs here.

@export var content_id: String = ""
@export var display_name: String = ""
@export var pronouns: String = ""
@export var adult_age: int = 21
@export var appearance: CharacterAppearance
@export var outfit: CharacterOutfit
@export_multiline var visual_summary: String = ""
@export_multiline var art_direction: String = "Photorealistic, grounded lighting, natural anatomy, detailed materials and restrained post-processing."
