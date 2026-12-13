# Architecture Overview

## 1. Architectural style
Use a modular monolith: one Godot application with clearly bounded systems. Modules communicate through typed APIs, signals, and data contracts. Do not introduce microservices or a plugin for every feature.

## 2. Runtime layers
1. **Presentation** — scenes, UI, animation, audio and visual effects.
2. **Gameplay** — combat, characters, inventory, quests, creatures and progression.
3. **Domain/data** — definitions, rules, IDs, validation and save models.
4. **Platform/core** — bootstrap, settings, event routing, persistence and diagnostics.

Dependencies point inward toward stable contracts. Domain rules must not depend on UI nodes. Content definitions must not own transient runtime state.

## 3. Content versus runtime
- Definitions are reusable authored data (prefer custom Resources).
- Instances represent one runtime or owned copy of a definition.
- Runtime state is mutable and must not modify shared definitions.
- Every persistent definition receives a stable string ID. Display names are never identifiers.
- Validate references when loading content and report actionable errors.

## 4. Communication
Prefer direct typed method calls when a caller knows its dependency. Use signals for notifications and decoupled reactions. Reserve the global event bus for cross-module events with multiple independent listeners. Avoid stringly-typed event names.

## 5. Autoload policy
Autoload only process-wide services with clear ownership, currently the event bus and save service. Do not turn every manager into a singleton. Scene-local and gameplay objects should be composed in scenes or configured through explicit setup methods.

## 6. World scale
World streaming belongs to the world module. Divide the world into independently loadable regions/cells; keep persistent world state separate from loaded scene nodes. Use LOD, visibility, navigation and update budgets based on profiling. Do not load the entire world at startup.

## 7. Multiplayer readiness
Keep authority and ownership decisions explicit in gameplay APIs. Avoid relying on local node paths as permanent identity. Do not implement networking until the single-player simulation and persistence contracts are stable.

## 8. Persistence
Save versioned data, stable IDs and explicit runtime state. Never serialize arbitrary scene trees as the primary save format. Add migration functions when the schema changes. Write to a temporary file before replacing the active save.

## 9. Testing
Test pure domain rules without scenes where possible. Add integration tests for module boundaries, save/load, content validation and world lifecycle. Keep deterministic logic separate from presentation and frame timing.

## 10. Growth rule
Create a module when it has a distinct responsibility and a real first use. Avoid empty placeholder subsystems and speculative abstractions.
