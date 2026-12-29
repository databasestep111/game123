extends CharacterFacialFeature
class_name CharacterNoseProfile
## Nose-specific bridge, tip, alar, nostril and cartilage guidance.

@export_enum("Straight", "Soft concave", "Soft convex", "Gentle slope") var bridge_profile: String = "Straight"
@export_range(0.60, 1.40, 0.01) var bridge_width_ratio: float = 0.92
@export_range(0.60, 1.50, 0.01) var bridge_projection_ratio: float = 1.0
@export_range(0.60, 1.50, 0.01) var radix_height_ratio: float = 1.0
@export_enum("Soft rounded", "Refined rounded", "Defined", "Subtle bulb") var tip_shape: String = "Soft rounded"
@export_range(-15.0, 25.0, 0.1) var tip_rotation_degrees: float = 4.0
@export_range(0.60, 1.50, 0.01) var alar_width_ratio: float = 0.95
@export_enum("Oval", "Soft teardrop", "Narrow oval", "Rounded") var nostril_shape: String = "Soft teardrop"
@export_range(-20.0, 20.0, 0.1) var nostril_axis_degrees: float = 0.0
@export_range(0.0, 1.0, 0.01) var columella_definition: float = 0.45
@export_range(0.0, 1.0, 0.01) var alar_groove_definition: float = 0.35
@export_multiline var cartilage_notes: String = "Resolve the lower lateral cartilages, tip lobule, soft triangle and nostril rims as continuous believable forms."
@export_multiline var transition_notes: String = "Blend radix into the glabella and bridge into the tip; maintain smooth cheek, alar and philtrum transitions."
@export_multiline var underside_reference_notes: String = "Check the underside view for nostril symmetry, columella shape and alar attachment; avoid a flat or stamped nostril cutout."
