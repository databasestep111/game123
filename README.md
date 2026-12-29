# Fantasy RPG — Godot 4

A modular, data-driven 3D fantasy RPG built with Godot 4 and GDScript.

## Current game stage

**Stage 1 — World foundation: The Elderwild terrain.** The first development stage is establishing the initial biome's procedural ground and terrain foundation. This is a technical foundation, not yet a playable level; scene composition and integration will follow after validation.

## Project status
This branch establishes the first maintainable project foundation. It is an architecture scaffold, not a completed game. Validate it in the pinned Godot version before building the first playable slice.

## Architecture
- `game/`: reusable runtime systems and gameplay logic.
- `content/`: authored game-specific definitions and data.
- `scenes/`: Godot scenes composed from reusable systems.
- `assets/`: source art, audio, animation and visual resources.
- `resources/`: shared Godot Resource types and common assets.
- `addons/`: editor plugins and approved extensions.
- `tests/`: automated tests and fixtures.
- `tools/`: editor and content-pipeline utilities.
- `docs/`: architecture decisions and development standards.

Read [Architecture](docs/ARCHITECTURE.md), [Development Rules](docs/DEVELOPMENT.md) and [Roadmap](docs/ROADMAP.md).

## Principles
1. Build a modular monolith first; avoid premature distributed systems.
2. Keep reusable mechanics separate from authored game content.
3. Prefer typed GDScript, focused classes and explicit dependencies.
4. Use stable IDs for persistent content and save data.
5. Profile before optimizing; treat world streaming as a dedicated subsystem.
6. Keep `main` stable and develop features on branches.

## Engine
Target: Godot 4.x. Pin the exact minor version and renderer when the first playable project is created.
