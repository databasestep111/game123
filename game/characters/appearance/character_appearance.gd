extends Resource
class_name CharacterAppearance
## Appearance-only data shared by all character presets.
## Geometry remains in imported 3D assets; this resource describes and styles it.

@export var face: CharacterFaceProfile
@export var hair: CharacterHairProfile
@export var body: CharacterBodyProfile
@export var surfaces: CharacterSurfaceProfile
@export var model_assets: CharacterModelAssetSet

@export_multiline var realism_notes: String = "Use believable adult anatomy, subtle facial asymmetry, layered hair, physically plausible skin response and real garment construction. Avoid exaggerated proportions or a plastic finish."
