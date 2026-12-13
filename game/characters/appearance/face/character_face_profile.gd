extends Resource
class_name CharacterFaceProfile
## Feature-by-feature face design. The referenced resources can be edited independently.

@export var overall_shape: String = "Balanced natural adult face."
@export var forehead_and_temple_notes: String = ""
@export var cheekbone_notes: String = ""
@export var facial_harmony_notes: String = "Maintain believable anatomy and subtle asymmetry."
@export var eyes: CharacterFacialFeature
@export var nose: CharacterFacialFeature
@export var lips: CharacterFacialFeature
@export var brows: CharacterFacialFeature
@export var ears: CharacterFacialFeature
@export var jawline: CharacterFacialFeature
@export_multiline var portrait_styling_notes: String = "Natural grooming and understated editorial styling. Preserve skin texture and facial character."
