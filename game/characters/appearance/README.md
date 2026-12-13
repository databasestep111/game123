# Character appearance data

This folder contains reusable, data-driven appearance schemas and Godot presentation helpers. Character presets live under `presets/`; imported production geometry and authored textures remain separate assets.

## Resource layers

- `CharacterVisualProfile`: stable character identity and top-level references.
- `CharacterAppearance`: face, skin detail, hair, body, PBR surfaces and imported model references.
- `CharacterFaceProfile`: typed references to six independently editable facial feature resources.
- `CharacterEyeProfile`, `CharacterNoseProfile`, `CharacterLipProfile`, `CharacterBrowProfile`, `CharacterEarProfile`, `CharacterJawlineProfile`: feature-specific sculpt, proportion, topology and texture guidance.
- `CharacterSkinDetailProfile`: skin tone, pore and microtexture settings, regional variation and explicit freckle controls.
- `CharacterHairProfile`: style, pattern, density, clumping, flyaways, colour variation and LOD notes.
- `CharacterBodyProfile`: adult anatomy landmarks, proportions, rigging and deformation guidance.
- `CharacterSurfaceProfile`: PBR colours, roughness, optional albedo/normal/roughness maps.
- `CharacterOutfit`: clothing descriptions, colours and fabric response settings.

## Feature authoring

Every face part has its own typed Resource script and its own character-specific `.tres` resource. Edit Luna and Kai independently under their respective `presets/<name>/face/` folders. Shared schema fields store common identity and reference notes; specialised schemas add controls only meaningful to that feature.

Luna's skin detail resource explicitly disables freckles and sets freckle density to zero. Keep the surface notes and any future texture masks consistent with that setting.

## Applying materials

Call `CharacterAppearanceApplier.apply(model_root, visual_profile)` after a character scene has been instantiated and production mesh nodes are available. Imported mesh nodes can be placed in the relevant groups: `character_skin`, `character_hair`, `character_clothing_upper`, `character_clothing_lower`, `character_footwear`, and optionally `character_clothing_outer`.

## Procedural first-pass geometry

The scripts in `game/characters/procedural/` generate the initial in-engine model blockouts. They build separate body, face, hair and outfit branches from the approved appearance profiles. This provides real editable Godot mesh geometry for proportion checks and scene integration.

The procedural geometry is a starting blockout, not a substitute for production sculpting, retopology, UVs, authored skin/fabric textures, hair grooming or humanoid rigging. Replace each generated branch with higher quality assets as those become available; keep the profiles as the appearance source of truth.

No movement, animation, combat, stats, inventory, dialogue or story behaviour is added by this appearance layer.
