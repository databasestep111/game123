# Procedural character foundation

This folder builds the first in-engine, appearance-only character blockouts for Luna and Kai.

## What is generated

- Separate body, face, hair and outfit branches.
- Real Godot `MeshInstance3D` geometry using smooth parametric primitives.
- Independent named facial meshes for the skull, jaw, ears, eyes, iris, pupil, eyelids, brows, nose and lips.
- Separate hair masses and clumps.
- Separate garment geometry for Luna's red crop top and black leggings, and Kai's off-white T-shirt and charcoal joggers.
- Basic attachment-point nodes for future scene integration.
- A pair validator that checks the approved profile relationship, including Kai's greater height.

## Approved stature

- Luna: 1.70 m.
- Kai: 1.84 m.
- Kai is 0.14 m taller than Luna.

The model builder reads each character's height from its existing `CharacterBodyProfile`. The values above live in the character preset resources, not in duplicated constants.

## Scene entry points

- `game/characters/scenes/luna/luna.tscn`
- `game/characters/scenes/kai/kai.tscn`
- `game/characters/scenes/character_showcase.tscn`

Open `character_showcase.tscn` to preview both procedural models under a basic three-light setup.

## Important asset-quality boundary

These are genuine generated 3D meshes and are useful as a first proportioned model blockout inside Godot. They are **not** finished photorealistic character assets. Smooth primitive geometry cannot replace sculpted anatomy, retopology, UVs, authored skin/fabric textures, strand-based hair grooming or a production humanoid rig. Those remain later asset-production steps. The procedural branches are intentionally separated so those higher-quality assets can replace individual branches without rewriting the character profile system.

No gameplay behaviour is included: no movement, animation controller, combat, stats, inventory, dialogue or story logic.


## Geometry and mobile detail

- `character_procedural_mesh.gd` builds connected UV-mapped lofts and tubes with generated normals.
- `character_procedural_anatomy.gd` supplies reusable torso, neck and limb profiles.
- `character_procedural_detail.gd` supplies reusable eye-rim, seam, fold and flyaway helpers.
- `character_model_diagnostics.gd` reports missing branches and material groups without changing the model.
- `character_model_lod_controller.gd` hides decorative micro-detail at distance while preserving the main silhouette.

The procedural system remains a preview foundation. Connected surfaces improve the silhouette compared with isolated primitives, but production likeness still requires authored sculpting, retopology, texture maps, groomed hair and rigging.
