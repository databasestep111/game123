# Character appearance content

This directory is the character-specific content source for Luna and Kai. Each character has one authored visual profile that records identity, facial structure, skin, hair, silhouette, outfit and modelling direction.

## Character profiles

- `luna/luna_visual_profile.tres` — Luna, adult Korean woman, age 24.
- `kai/kai_visual_profile.tres` — Kai, adult Korean man, age 25.

## Approved visual constraints

### Luna
- Warm olive skin and a completely freckle-free face.
- No freckles, beauty marks, moles, spot clusters or decorative face overlays.
- Hazel-green monolid eyes, long chestnut waves and natural Korean facial structure.
- Red fitted crop top, black high-waisted leggings and simple black trainers.

### Kai
- Warm medium skin, deep brown eyes, dark textured hair and faint natural stubble.
- Plain off-white regular-fit cotton T-shirt, charcoal joggers and simple casual trainers.
- No overshirt or jacket in the approved primary outfit.

## Shared data contracts

The profiles use reusable Resources in `game/characters/appearance/`:

- `CharacterAppearance` stores face, hair, skin, silhouette and realism notes.
- `CharacterOutfit` stores garment descriptions, palette colours and fabric notes.
- `CharacterVisualProfile` combines the appearance and outfit into one stable content record.

The more granular feature profiles under `game/characters/presets/` are supplementary authoring data. Keep their values consistent with the approved character-specific profiles in this directory.

## Scope and asset status

These Resources describe intended appearance only. They do not add movement, animation logic, combat, dialogue, stats, inventory or story behaviour.

They are not 3D models. Actual in-game characters still require authored mesh geometry, a compatible rig, UVs, texture maps, hair geometry and character scenes. The profile data is the visual source of truth those assets must follow.

Keep shared systems reusable and character-specific decisions inside each character's own folder. Do not silently change the approved face, hairstyle, age or signature outfit when producing assets.
