extends Resource
class_name GameEvent

@export var id := ""
@export var display_name := ""
@export var description := ""
@export var effect_signal := ""

func trigger(payload := {}) -> void:
    if effect_signal == "":
        return
    if not SignalBus.has_signal(effect_signal):
        push_warning("Effect signal %s is not registered on SignalBus" % effect_signal)
        return
    SignalBus.emit_signal(effect_signal, payload)
