extends Resource
class_name CharacterFacialFeature
## Shared authored data for one independently editable facial feature.
## Geometry, topology and final textures live in the imported 3D asset.

enum FeatureKind { EYES, NOSE, LIPS, BROWS, EARS, JAWLINE }

@export var feature_id: StringName = &""
@export var feature_kind: FeatureKind = FeatureKind.EYES
@export_multiline var shape_description: String = ""
@export_multiline var distinctive_details: String = ""
@export_multiline var natural_asymmetry: String = "Keep subtle, believable left-to-right variation."
@export_multiline var surface_detail: String = "Preserve natural transitions; avoid a painted-on or overly smooth look."
@export var display_color: Color = Color.WHITE
@export_multiline var modelling_notes: String = "Use clean, deformation-aware topology and preserve the approved reference silhouette."
@export_multiline var texture_notes: String = "Use high-frequency detail sparingly; preserve natural material response at close and gameplay distances."
@export_multiline var reference_consistency_notes: String = "Keep the feature recognisable and consistent across front, side, three-quarter and close-up views."
@export_multiline var avoid_notes: String = "Avoid exaggerated proportions, mirrored perfection, harsh edges and stylised shortcuts."

func has_core_description() -> bool:
	return not shape_description.strip_edges().is_empty() and not distinctive_details.strip_edges().is_empty()
