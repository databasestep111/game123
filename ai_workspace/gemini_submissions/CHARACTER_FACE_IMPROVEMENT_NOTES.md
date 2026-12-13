# Character face improvement — reference-matched update

Status: **Connected to the procedural model builder; not yet Godot-compiled or visually tested.**

## Reference authority
The supplied Dola reference image is the source of truth for Luna and Kai. Luna's face, skin, eye tone, hair silhouette and outfit must follow the image rather than generic preset defaults. The original Gemini submission remains preserved unchanged.

## Changes made
1. Updated the improved procedural face builder to read Luna's authored eye, nose and lip proportions from her CharacterFaceProfile, plus skin, eye and lip colours from CharacterSurfaceProfile.
2. Connected CharacterModelBuilder to CharacterProceduralFaceImproved.build_from_visual_profile(), so the improved face code is now the builder's active face path.
3. Updated Luna's authored face description to the supplied reference: softly tapered oval face, natural East Asian features, almond monolid eyes, refined straight nose, gently rounded cheeks and natural rose lips.
4. Adjusted Luna's palette toward the reference's light warm-beige skin and warm brown-hazel eyes with subtle amber/olive detail. Kept her chestnut waves and red crop top with black leggings.
5. Updated Kai's outfit profile to match the plain white T-shirt, charcoal joggers and light grey trainers in the reference.
6. Retained compatibility fixes: no unsupported standard-material SSS properties, no separate upper eyelid fold for Luna's monolid, and stubble uses the general face-detail group.

## Files changed
- ai_workspace/gemini_submissions/character_procedural_face_improved.gd
- game/characters/procedural/character_model_builder.gd
- game/characters/presets/luna/face/luna_face.tres
- game/characters/presets/luna/materials/luna_surfaces.tres
- game/characters/presets/luna/face/luna_eyes.tres
- game/characters/presets/kai/outfit/kai_outfit.tres

## Limitations
- The face is still generated from overlapping ellipsoids and lofted tubes. It is a procedural preview, not a photorealistic sculpt.
- The code has not been compiled or run in Godot, and no Android visual/performance test has been performed.
- The supplied image is a 2D reference; it guides proportions and appearance but does not provide a 3D mesh.
- Check the model from front, side, rear and three-quarter views in Godot before treating the result as approved.
