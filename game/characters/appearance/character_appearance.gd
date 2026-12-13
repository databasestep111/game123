extends Resource
class_name CharacterAppearance
## Reusable, appearance-only description of an adult character.
## This resource stores authored design data; it does not generate a 3D mesh.

@export var skin_tone: Color = Color(0.72, 0.56, 0.45, 1.0)
@export var skin_undertone: String = "neutral"
@export var skin_detail_notes: String = "Natural skin variation with subtle tonal detail."
@export var face_shape: String = "oval"
@export var eye_description: String = "Natural eye shape with a clear, expressive gaze."
@export var eye_color: Color = Color(0.25, 0.18, 0.12, 1.0)
@export var eyebrow_description: String = "Natural brows with individual hair detail."
@export var nose_and_lips_notes: String = "Believable facial proportions and subtle asymmetry."
@export var hair_style: String = "Natural, layered hairstyle."
@export var hair_color: Color = Color(0.12, 0.08, 0.06, 1.0)
@export var hair_detail_notes: String = "Layered strands, soft flyaways and realistic hair breakup."
@export var facial_details: String = "Subtle, distinctive details; avoid a plastic or overly airbrushed finish."
@export var silhouette_description: String = "Natural, believable adult proportions; no exaggerated anatomy."
@export var posture_description: String = "Relaxed, confident posture with a natural centre of balance."
@export_multiline var realism_notes: String = "Use realistic anatomy, natural facial asymmetry, grounded skin response and physically plausible hair. Keep the result recognisably human rather than stylised."
