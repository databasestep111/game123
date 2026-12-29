extends CharacterFacialFeature
class_name CharacterJawlineProfile
## Lower-face, mandibular angle, chin and jaw-to-neck transition guidance.

@export_enum("Soft tapered", "Oval", "Oval-rectangular", "Defined angular", "Rounded") var jaw_shape: String = "Soft tapered"
@export_range(0.70, 1.35, 0.01) var jaw_width_ratio: float = 0.96
@export_range(90.0, 145.0, 0.1) var mandibular_angle_degrees: float = 122.0
@export_range(0.60, 1.40, 0.01) var chin_width_ratio: float = 0.86
@export_range(0.60, 1.50, 0.01) var chin_projection_ratio: float = 1.0
@export_range(0.60, 1.40, 0.01) var lower_face_height_ratio: float = 1.0
@export_range(0.0, 1.0, 0.01) var chin_cleft_definition: float = 0.0
@export_range(0.0, 1.0, 0.01) var masseter_definition: float = 0.24
@export_multiline var jaw_transition_notes: String = "Blend cheek, mandibular body, jaw angle and chin as one coherent lower-face structure; avoid a razor-sharp artificial contour."
@export_multiline var neck_transition_notes: String = "Resolve the mandibular underside into the submental area and neck with believable soft tissue, tendon landmarks and natural shadow falloff."
@export_multiline var profile_check_notes: String = "Validate chin projection, nose-lip-chin relationship and jaw-to-neck angle in side and three-quarter views."
