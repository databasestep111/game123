# Character appearance content

This directory is the character-specific content source for Luna and Kai. Each character has one authored visual profile that records identity, facial structure, skin, hair, silhouette, outfit and modelling direction.

## Character profiles

- `luna/luna_visual_profile.tres` — Luna, adult Korean woman, age 24.
- `kai/kai_visual_profile.tres` — Kai, adult Korean man, age 25.

## Approved visual constraints

### Luna
- Height: 1.70 m.
- Warm olive skin and a completely freckle-free face.
- No freckles, beauty marks, moles, spot clusters or decorative face overlays.
- Hazel-green monolid eyes, long chestnut waves and natural Korean facial structure.
- Red fitted crop top, black high-waisted leggings and simple black trainers.

### Kai
- Height: 1.84 m; 14 cm taller than Luna.
- Warm medium skin, deep brown eyes, dark textured hair and faint natural stubble.
- Plain off-white regular-fit cotton T-shirt, charcoal joggers and simple casual trainers.
- No overshirt or jacket in the approved primary outfit.

## Shared data contracts

The profiles use reusable Resources in `game/characters/appearance/`:

- `CharacterAppearance` stores face, hair, skin, silhouette and imported model references.
- `CharacterOutfit` stores garment descriptions, palette colours and fabric notes.
- `CharacterVisualProfile` combines the appearance and outfit into one stable content record.

The more granular feature profiles under `game/characters/presets/` are supplementary authoring data. Keep their values consistent with the approved character-specific profiles in this directory.

## Model implementation and asset status

The first procedural Godot model blockouts live in `game/characters/procedural/`, with reusable scenes in `game/characters/scenes/`. They create actual runtime mesh geometry from the appearance profiles, with separate branches for the body, face, hair and clothes.

These are proportioned first-pass 3D blockouts, not final photorealistic assets. Production characters still require sculpted mesh geometry, clean topology, UVs, authored texture maps, strand-groomed hair and a humanoid rig.

These Resources describe appearance only. They do not add movement, animation logic, combat, dialogue, stats, inventory or story behaviour.

Keep shared systems reusable and character-specific decisions inside each character's own folder. Do not silently change the approved face, hairstyle, age or signature outfit when producing assets.
