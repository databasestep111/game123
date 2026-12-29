extends Resource
class_name CharacterOutfit
## Appearance-only outfit specification. Meshes are supplied by character model assets.

@export var upper_body: String = "Everyday top."
@export var upper_color: Color = Color(0.82, 0.82, 0.82, 1.0)
@export var lower_body: String = "Everyday trousers."
@export var lower_color: Color = Color(0.12, 0.12, 0.14, 1.0)
@export var outer_layer: String = "None."
@export var outer_color: Color = Color(0.2, 0.2, 0.22, 1.0)
@export var footwear: String = "Everyday shoes."
@export var footwear_color: Color = Color(0.12, 0.12, 0.12, 1.0)
@export var accessories: String = "Minimal accessories."

@export_range(0.0, 1.0, 0.01) var upper_fabric_roughness: float = 0.82
@export_range(0.0, 1.0, 0.01) var lower_fabric_roughness: float = 0.86
@export_range(0.0, 1.0, 0.01) var footwear_roughness: float = 0.78

@export_multiline var fabric_and_fit_notes: String = "Use believable garment construction, opaque fabrics, natural folds, seams, stitching, hems and fabric response. Clothing should fit comfortably and deform cleanly with the rig."
