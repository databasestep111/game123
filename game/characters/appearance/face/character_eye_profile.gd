extends CharacterFacialFeature
class_name CharacterEyeProfile
## Eye-specific sculpt, iris, lid, lash and surface guidance.

@export_enum("Almond", "Round", "Downturned almond", "Upturned almond", "Hooded") var eye_shape: String = "Almond"
@export_enum("Monolid", "Subtle low crease", "Defined crease", "Hooded crease") var eyelid_structure: String = "Subtle low crease"
@export_range(0.70, 1.35, 0.01) var interocular_spacing_ratio: float = 1.0
@export_range(1.40, 3.20, 0.01) var width_to_height_ratio: float = 2.2
@export_range(-12.0, 12.0, 0.1) var outer_corner_tilt_degrees: float = 2.0
@export_range(0.0, 1.0, 0.01) var upper_lid_coverage: float = 0.18
@export_range(0.0, 1.0, 0.01) var lower_lid_fullness: float = 0.22
@export_range(0.25, 0.55, 0.01) var iris_diameter_to_eye_width: float = 0.43
@export_range(0.15, 0.40, 0.01) var pupil_diameter_to_iris: float = 0.28
@export var iris_base_color: Color = Color(0.28, 0.30, 0.14, 1.0)
@export var iris_inner_ring_color: Color = Color(0.48, 0.31, 0.12, 1.0)
@export var iris_outer_ring_color: Color = Color(0.14, 0.18, 0.09, 1.0)
@export var sclera_tint: Color = Color(0.88, 0.86, 0.81, 1.0)
@export_range(0.0, 1.0, 0.01) var iris_fibre_definition: float = 0.85
@export_range(0.0, 1.0, 0.01) var corneal_gloss: float = 0.82
@export_range(0.0, 1.0, 0.01) var wetline_definition: float = 0.65
@export_range(0.0, 1.0, 0.01) var eyelash_density: float = 0.55
@export_range(0.0, 12.0, 0.1) var upper_lash_length_mm: float = 6.0
@export_multiline var iris_pattern_notes: String = "Build a radial iris pattern with layered crypts, fine fibres, a restrained limbal ring and subtle colour variation."
@export_multiline var lid_and_socket_notes: String = "Define the orbital rim, tear trough, inner and outer canthi, lid margin and natural lid thickness without over-sharpening."
@export_multiline var eye_asset_notes: String = "Keep eyeball, iris, pupil, cornea, tearline and lashes as separable material or mesh regions where the model pipeline supports it."
