# Boilerplate Architecture Notes

This boilerplate ships with the same conceptual layers outlined in Project Zero's documentation:

- `Resources` autoload crawls the `res://resources` folder and registers `.tres` definitions keyed by their script IDs.
- `SaveFile` manages canonical game state, autosaves, and dispatches signals when data changes.
- `Locale` wraps localization lookups and announces language changes.
- `Audio` demonstrates how to react to bus events from gameplay.
- `Scene` centralizes scene swaps and calls an optional `bootstrap()` hook on instantiated scenes.
- `SignalBus` lists the cross-system events used by the demo and doubles as the extension point for your own features.

The included main scene (`res://scenes/main.tscn`) shows how a UI layer can remain declarative:

1. It queries definitions via `Resources` (see `resources/example_generator.tres`).
2. It mutates state through `SaveFile`, letting the manager handle persistence and secondary effects.
3. It reacts to `SignalBus` events to keep the interface synchronized.

Add new gameplay features by creating dedicated controller nodes that emit signals and manager nodes that listen for them—replicating the production architecture in a lightweight package.
