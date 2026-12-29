extends Resource
class_name CharacterBodyProfile
## Adult body and silhouette guidance for modelling and rigging.
## Use these notes as an anatomy brief, not as a replacement for a proper base mesh.

@export_range(1.2, 2.2, 0.01) var height_m: float = 1.75
@export_range(6.5, 8.5, 0.01) var head_height_units: float = 7.5
@export var silhouette_description: String = "Natural, balanced adult proportions."
@export var proportion_notes: String = "Use anatomically plausible proportions, believable joint placement and natural variation. Avoid exaggerated anatomy."
@export var posture_description: String = "Relaxed, confident posture with a natural centre of balance."
@export var head_and_neck_notes: String = "Keep skull volume, jaw hinge, neck length and cervical transitions anatomically coherent."
@export var shoulder_and_torso_notes: String = ""
@export var pelvis_and_hip_notes: String = "Use a plausible pelvis block, clear hip landmarks and natural transitions into the upper legs."
@export var arm_and_hand_notes: String = "Model palms, knuckles, fingertips and nail beds with clear but natural anatomy."
@export var leg_and_foot_notes: String = "Use believable knee, ankle and foot structure; ensure the feet sit naturally in footwear."
@export_multiline var anatomy_landmark_notes: String = "Check clavicles, sternum, ribcage, pelvis, elbows, wrists, knees and ankles from front, side and rear views."
@export_multiline var rigging_notes: String = "Use a clean humanoid skeleton, sensible joint pivots, deformation-friendly topology and sufficient edge flow around shoulders, elbows, hips and knees."
@export_multiline var deformation_notes: String = "Check shoulder elevation, elbow flexion, wrist rotation, hip flexion, knee flexion, ankle roll and neck rotation. Avoid collapsing joints or garment intersections."
