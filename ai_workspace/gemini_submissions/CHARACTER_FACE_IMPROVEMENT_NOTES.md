# Character face improvement candidate

Status: **review candidate only — not integrated or Godot-tested**.

## Files
- Original Gemini submission: `geminis_code_here` (preserved unchanged).
- Improved candidate: `character_procedural_face_improved.gd`.
- Existing production builder remains unchanged.

## Improvements applied
1. Uses a unique class name, `CharacterProceduralFaceImproved`, so the candidate can coexist with the current `CharacterProceduralFace`.
2. Adds `build_from_visual_profile()`, which reads the existing `CharacterVisualProfile` and `CharacterSurfaceProfile` resources. It supplies the approved skin, eye, lip and hair-derived brow colours rather than relying on unrelated hard-coded defaults.
3. Derives Kai's soft-skin, highlight, cheek, shadow, crease and stubble colours from his actual skin colour.
4. Removes unsupported StandardMaterial3D subsurface-scattering property names. The project uses GL Compatibility; standard-material SSS is not supported by Compatibility or Mobile renderers.
5. Removes the separate upper eyelid fold from Luna's monolid setup.
6. Places the stubble mesh in the general face-detail group rather than the eyebrow group.
7. Keeps the original public `build()` signature available in the candidate for comparison and later integration.

## Suggested builder change (not applied)
In `game/characters/procedural/character_model_builder.gd`, replace the existing `CharacterProceduralFace.build(...)` call with:

```gdscript
CharacterProceduralFaceImproved.build_from_visual_profile(
    face_root,
    profile,
    height_m
)
```

This is an integration proposal only. Do not remove the original script until the candidate parses and renders correctly in the target Godot version.

## Important limitations
- The face remains procedural overlapping ellipsoids and lofted tubes; it is a detailed blockout, not a photorealistic sculpt.
- The generated eye layers and facial overlays still need visual inspection for intersections, shading seams and scale.
- The geometry has not been run in Godot. Static code review cannot confirm parser success, mesh winding in every case, or Android frame-time cost.
- Subsurface scattering is intentionally not enabled for this project's current renderer.
- For higher realism, the next meaningful step is replacing the main head mass with a continuous authored head mesh and using texture maps for pores, skin roughness, eyelid transitions and subtle facial colour variation.
