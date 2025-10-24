# Service-Driven Godot Boilerplate

This template reproduces the architecture described for Project Zero in a minimal, self-contained Godot project. Copy the `boilerplate` directory to a new location and open it with Godot 4 to start a new incremental/management game with the same service-oriented foundation.

## Features

- **Autoload singletons** for resources, save data, localization, audio, scene transitions, and global signals.
- **Data-driven content layer** powered by resource scripts (`ResourceGenerator`, `WorkerRole`, `TabDefinition`, `GameEvent`).
- **Event-driven flow** through `SignalBus`, keeping UI, audio, and persistence decoupled.
- **UI example scene** showing how controllers read from `SaveFile`, query `Locale`, and emit signals.
- **Persistence helper** that autosaves on an interval and mirrors the settings pipeline.

## Structure

```
boilerplate/
├── autoload/          # Service singletons registered in project.godot
├── resources/         # Base resource classes (instantiate `.tres` files alongside)
├── scenes/            # Example main scene using the architecture
├── ui/                # Scripts attached to UI nodes
└── project.godot      # Ready-to-open Godot project file
```

## Getting Started

1. Duplicate the `boilerplate` directory and rename it for your project.
2. Open the copied folder in Godot 4.
3. Add your own resource `.tres` files under `res://resources/` using the provided base classes.
4. Expand `SignalBus` with project-specific events and wire up controllers/managers that emit or listen for them.
5. Flesh out `SaveFile` with any state you need to persist and connect additional systems (prestige, audio routing, etc.).

Because the autoload scripts are intentionally lightweight, they are easy to extend while preserving the separation of concerns showcased in Project Zero.
