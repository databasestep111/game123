extends Resource
class_name CharacterFaceProfile
## Face aggregate. Each major feature is a dedicated typed resource.

@export var face_id: StringName = &""
@export var overall_shape: String = "Balanced natural adult face."
@export var forehead_and_temple_notes: String = ""
@export var cheekbone_notes: String = ""
@export var facial_harmony_notes: String = "Maintain believable anatomy and subtle asymmetry."
@export var eyes: CharacterEyeProfile
@export var nose: CharacterNoseProfile
@export var lips: CharacterLipProfile
@export var brows: CharacterBrowProfile
@export var ears: CharacterEarProfile
@export var jawline: CharacterJawlineProfile
@export_multiline var portrait_styling_notes: String = "Natural grooming and understated editorial styling. Preserve skin texture and facial character."
@export_multiline var reference_view_notes: String = "Compare front, side, three-quarter and close-up references. Keep feature spacing and silhouette consistent across every view."
@export_multiline var facial_topology_notes: String = "Use clean edge flow around eyelids, nostrils, lips, ears and jaw hinge. Keep deformation loops suitable for speech and expression."
