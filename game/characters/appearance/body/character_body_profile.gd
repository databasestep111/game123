extends Resource
class_name CharacterBodyProfile
## Adult body and silhouette guidance for modelling and rigging.
## Use these notes as an anatomy brief, not as a replacement for a proper base mesh.

@export_range(1.2, 2.2, 0.01) var height_m: float = 1.75
@export var silhouette_description: String = "Natural, balanced adult proportions."
@export var proportion_notes: String = "Use anatomically plausible proportions, believable joint placement and natural variation. Avoid exaggerated anatomy."
@export var posture_description: String = "Relaxed, confident posture with a natural centre of balance."
@export var shoulder_and_torso_notes: String = ""
@export var arm_and_hand_notes: String = "Model palms, knuckles, fingertips and nail beds with clear but natural anatomy."
@export var leg_and_foot_notes: String = "Use believable knee, ankle and foot structure; ensure the feet sit naturally in footwear."
@export_multiline var rigging_notes: String = "Use a clean humanoid skeleton, sensible joint pivots, deformation-friendly topology and sufficient edge flow around shoulders, elbows, hips and knees."
