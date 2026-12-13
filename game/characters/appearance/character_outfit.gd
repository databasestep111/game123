extends Resource
class_name CharacterOutfit
## Appearance-only clothing specification. Garments are descriptions until model assets are assigned.

@export var upper_body: String = "Simple everyday top."
@export var upper_color: Color = Color(0.82, 0.82, 0.82, 1.0)
@export var lower_body: String = "Simple everyday trousers."
@export var lower_color: Color = Color(0.12, 0.12, 0.14, 1.0)
@export var outer_layer: String = "None."
@export var outer_color: Color = Color(0.2, 0.2, 0.22, 1.0)
@export var footwear: String = "Everyday shoes."
@export var footwear_color: Color = Color(0.12, 0.12, 0.12, 1.0)
@export var accessories: String = "Minimal accessories."
@export_multiline var fabric_and_fit_notes: String = "Use believable garment construction, natural folds, seams, stitching and fabric response. Clothing should fit comfortably and remain opaque."
@export var fabric_roughness: float = 0.78
