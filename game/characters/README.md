# Character content

Character identity and visual presentation are kept separate from gameplay systems.

- `appearance/` contains shared resource schemas, material helpers, validation and application code.
- `presets/luna/` and `presets/kai/` contain editable, character-specific appearance resources.
- Facial features are independent resources so eyes, nose, lips, brows, ears and jawline can be refined separately.
- `procedural/` contains the first Godot-native procedural model builders.
- `scenes/` contains Luna, Kai and a two-character visual showcase.

## Character stature

Luna is 1.70 m tall. Kai is 1.84 m tall, making him 14 cm taller. These values are stored in the two character body profile resources and are consumed by the procedural model builder.

## Current model status

The procedural builders create actual named `MeshInstance3D` geometry for the body, face, hair and clothing. This is a first in-engine model blockout, not a finished photorealistic character. High-quality sculpted meshes, UVs, authored texture maps, strand-groomed hair and a humanoid rig are still needed for final production quality.

Open `game/characters/scenes/character_showcase.tscn` to preview both characters together.

For imported production models, keep assigning final assets through each character's `CharacterModelAssetSet` so the descriptive profile system remains the source of truth.
