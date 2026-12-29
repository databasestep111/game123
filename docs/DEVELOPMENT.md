# Development Standards

## GDScript
- Use typed variables, parameters and return values for public APIs.
- Use `snake_case` for files, functions and variables; `PascalCase` for classes.
- Prefer one primary class per file.
- Keep functions focused and avoid hidden global state.
- Document non-obvious invariants and public contracts.
- Use enums or typed data instead of unexplained numeric/string flags.

## Scenes and resources
- Keep reusable logic in scripts/resources and composition in scenes.
- Do not hard-code content-specific balance values into generic mechanics.
- Use stable IDs for content references and save records.
- Treat imported assets as source inputs; do not commit generated cache data.

## Git workflow
- Work on feature branches.
- Keep commits focused and descriptive.
- Do not commit secrets, tokens, local editor state or generated cache.
- Review diffs before merging to main.

## Quality gate
Before a system is complete:
1. It parses in the target Godot version.
2. Public APIs have types and clear ownership.
3. Invalid content fails with useful diagnostics.
4. Save/load behaviour is tested if state is persistent.
5. Scene lifecycle and cleanup are handled.
6. Performance is measured for high-frequency paths.
