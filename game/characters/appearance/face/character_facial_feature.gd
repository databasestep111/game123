extends Resource
class_name CharacterFacialFeature
## One authored facial feature. Kept separate so it can be refined independently.

enum FeatureKind { EYES, NOSE, LIPS, BROWS, EARS, JAWLINE }

@export var feature_kind: FeatureKind = FeatureKind.EYES
@export var shape_description: String = ""
@export var distinctive_details: String = ""
@export var natural_asymmetry: String = "Keep subtle, believable left-to-right variation."
@export var surface_detail: String = "Preserve natural transitions; avoid a painted-on or overly smooth look."
@export var display_color: Color = Color.WHITE
