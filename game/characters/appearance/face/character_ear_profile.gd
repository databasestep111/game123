extends CharacterFacialFeature
class_name CharacterEarProfile
## Ear-specific cartilage, attachment, lobe and head-integration guidance.

@export_range(0.75, 1.25, 0.01) var ear_height_ratio: float = 1.0
@export_range(0.70, 1.35, 0.01) var ear_width_ratio: float = 0.95
@export_range(0.0, 35.0, 0.1) var head_projection_degrees: float = 12.0
@export_enum("Attached", "Partially attached", "Detached") var earlobe_attachment: String = "Partially attached"
@export_enum("Small", "Medium", "Prominent") var tragus_scale: String = "Medium"
@export_range(0.0, 1.0, 0.01) var helix_definition: float = 0.72
@export_range(0.0, 1.0, 0.01) var antihelix_definition: float = 0.62
@export_range(0.0, 1.0, 0.01) var concha_depth: float = 0.58
@export_range(0.0, 1.0, 0.01) var lobe_fullness: float = 0.48
@export_multiline var cartilage_notes: String = "Form the helix, antihelix, triangular fossa, concha, tragus and antitragus as connected cartilage landmarks with soft transitions."
@export_multiline var attachment_notes: String = "Blend the root of the ear into the temporal head region. Check front, side and rear views so the ear does not float or intersect the hair."
@export_multiline var surface_notes: String = "Use thin-skin shading and restrained subsurface response; slightly vary tone at the rim and lobe without making the ear uniformly red."
