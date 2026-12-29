# Character scenes

- `luna/luna.tscn`: Luna's reusable character scene.
- `kai/kai.tscn`: Kai's reusable character scene.
- `character_showcase.tscn`: a two-character preview scene with floor, camera, environment and three-light presentation.

## Previewing on Android

Open the project in Godot, browse to `res://game/characters/scenes/character_showcase.tscn` in the FileSystem dock, open the scene, then use the run-current-scene command.

The characters build their first-pass mesh geometry when their scene enters the tree. The generated branches are named `Body_Geometry`, `Face_Geometry`, `Hair_Geometry`, `Outfit_Geometry` and `Attachment_Points`.

The preview is intended for checking proportions, appearance separation and scene loading. The models are not yet rigged and are not final photorealistic assets.
