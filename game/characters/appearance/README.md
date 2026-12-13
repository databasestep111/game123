# Appearance pipeline

This folder stores reusable appearance data and presentation helpers only.

## Resource layers

- `CharacterVisualProfile`: named character preset and its top-level references.
- `CharacterAppearance`: face, hair, body, surfaces and model asset references.
- `CharacterFaceProfile`: references six independently editable facial feature resources.
- `CharacterSurfaceProfile`: PBR colors, roughness, optional albedo/normal/roughness maps.
- `CharacterOutfit`: clothing descriptions, colors and fabric response settings.

## Applying materials

Call `CharacterAppearanceApplier.apply(model_root, visual_profile)` after the character scene has been instantiated. Imported mesh nodes must be placed in the relevant groups: `character_skin`, `character_hair`, `character_clothing_upper`, `character_clothing_lower`, `character_footwear`, and optionally `character_clothing_outer`.

This system styles existing geometry; it does not generate human anatomy or replace sculpting, retopology, UVs, rigging, hair grooming, clothing simulation or texture authoring.
