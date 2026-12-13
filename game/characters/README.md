# Character content

Character identity and visual presentation are kept separate from gameplay systems.

- `appearance/` contains shared resource schemas, material helpers, validation and application code.
- `presets/luna/` and `presets/kai/` contain editable, character-specific appearance resources.
- Facial features are independent resources so eyes, nose, lips, brows, ears and jawline can be refined separately.
- Imported meshes and textures are assigned through each character's `CharacterModelAssetSet`.

The current Luna and Kai presets are detailed modelling and material briefs. They do **not** include finished photorealistic geometry, a rig, groom, or texture images yet. Those must be created in a 3D package such as Blender and imported into Godot before the characters can render as complete humans.

For material application, tag imported `MeshInstance3D` nodes with the groups documented in `appearance/character_appearance_applier.gd`.
