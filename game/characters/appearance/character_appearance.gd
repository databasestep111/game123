extends Resource
class_name CharacterAppearance
## Appearance-only data shared by all character presets.
## Character geometry is assembled from procedural preview meshes or imported
## production assets; these resources describe and style either representation.

@export var face: CharacterFaceProfile
@export var skin_detail: CharacterSkinDetailProfile
@export var hair: CharacterHairProfile
@export var body: CharacterBodyProfile
@export var surfaces: CharacterSurfaceProfile
@export var model_assets: CharacterModelAssetSet

@export_multiline var realism_notes: String = "Use believable adult anatomy, subtle facial asymmetry, layered hair, physically plausible skin response and real garment construction. Avoid exaggerated proportions or a plastic finish."
@export_multiline var consistency_notes: String = "The approved face, hair silhouette, skin tone and clothing must remain recognisable across front, side, rear, three-quarter and close-up views."
