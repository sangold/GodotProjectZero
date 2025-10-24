extends Node

@export var music_bus := "Music"
@export var sfx_bus := "SFX"

func _ready() -> void:
    SignalBus.main_ready.connect(_on_main_ready)
    SignalBus.resource_generated.connect(_on_resource_generated)

func play_music(stream: AudioStream) -> void:
    if stream == null:
        return
    var player := AudioStreamPlayer.new()
    player.bus = music_bus
    player.stream = stream
    player.autoplay = false
    add_child(player)
    player.play()

func play_sfx(stream: AudioStream) -> void:
    if stream == null:
        return
    var player := AudioStreamPlayer.new()
    player.bus = sfx_bus
    player.stream = stream
    player.one_shot = true
    add_child(player)
    player.play()

func _on_main_ready() -> void:
    # Placeholder hook for custom music selection.
    pass

func _on_resource_generated(id: String, amount: int) -> void:
    # Example hook that could play feedback audio.
    pass
