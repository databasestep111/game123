extends CharacterFacialFeature
class_name CharacterBrowProfile
## Brow-specific shape, hair flow, density and grooming guidance.

@export_enum("Soft arch", "Mostly straight", "Gentle angled arch", "Low arch", "Rounded arch") var brow_shape: String = "Soft arch"
@export_range(0.0, 1.0, 0.01) var brow_density: float = 0.76
@export_range(0.0, 1.0, 0.01) var brow_thickness: float = 0.58
@export_range(0.0, 1.0, 0.01) var arch_position: float = 0.62
@export_range(0.0, 1.0, 0.01) var tail_taper: float = 0.72
@export_range(0.0, 1.0, 0.01) var inner_brow_softness: float = 0.7
@export var brow_color: Color = Color(0.20, 0.12, 0.075, 1.0)
@export_multiline var hair_flow_notes: String = "Use individually groomed brow hairs: mostly upward at the inner brow, gradually sweeping outward through the body and tapering toward the tail."
@export_multiline var grooming_notes: String = "Keep the brow naturally full and tidy. Preserve small gaps and directional variation instead of a sharp cosmetic stencil."
@export_multiline var placement_notes: String = "Check brow ridge, eye socket and forehead together in front and three-quarter views; keep the brows separate from the eyelid silhouette."
