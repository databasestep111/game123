# Character appearance content

This folder contains authored, appearance-only character profiles.

## Current characters

- `luna/luna_visual_profile.tres` — Luna, adult woman, age 22.
- `kai/kai_visual_profile.tres` — Kai, adult man, age 23.

## Shared data contracts

The profiles use reusable Resources in `game/characters/appearance/`:

- `CharacterAppearance` stores face, hair, skin, silhouette and realism notes.
- `CharacterOutfit` stores garment descriptions, palette colours and fabric notes.
- `CharacterVisualProfile` combines the appearance and outfit into one stable content record.

## Scope

These Resources describe the intended appearance only. They do not add movement, animation logic, combat, dialogue, stats, inventory or story behaviour.

They are also not 3D models. To render fully realistic characters in-game, add properly licensed mesh, rig, texture and hair assets, then connect those assets to character scenes. The profile data is the source of truth for matching those assets to the intended design.

Keep the characters data-driven: shared appearance code belongs in the reusable Resources, while individual character details belong in their own content folder.
