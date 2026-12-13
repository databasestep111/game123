# ADR 0001: Modular Monolith

- Status: Accepted
- Decision: Start as one Godot project with explicit module boundaries.
- Reason: It keeps iteration and debugging simple while allowing systems to evolve independently.
- Consequence: Modules must avoid circular dependencies and expose small stable contracts. Separate processes/services are not justified at this stage.
