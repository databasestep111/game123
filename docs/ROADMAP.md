# Technical Roadmap

## Stage 1 — World foundation: The Elderwild
- [x] Add the initial Elderwild procedural terrain foundation to `game/world/terrain/`.
- [x] Keep terrain generation as a reusable world-module system, separate from scene composition.
- [ ] Validate the terrain script in the project's Godot 4 version.
- [ ] Create the first Elderwild world scene and connect the terrain generator.
- [ ] Profile chunk generation and collision on the target Android device.

## Foundation (current)
- [x] Establish modular project layout and conventions.
- [x] Add initial typed domain resources and service contracts.
- [ ] Open in the pinned Godot 4 version and run parser/import validation.
- [ ] Add automated test runner and CI validation.

## First playable slice
- [ ] Boot scene and player scene composition.
- [ ] Third-person movement and camera.
- [ ] Interaction contract and one interactable object.
- [ ] One sword definition, equipment flow and basic combat loop.
- [ ] One creature with a small finite-state AI.
- [ ] Save/load of player position, inventory and progression.

## Vertical expansion
- [ ] Region streaming prototype and world-state persistence.
- [ ] Quest lifecycle and dialogue conditions.
- [ ] Loot, crafting and economy.
- [ ] Content validation and authoring tools.
- [ ] Performance profiling on target devices.

## Later
- [ ] Advanced world simulation and large-scale content.
- [ ] Multiplayer implementation only if the design requires it.
