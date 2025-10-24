extends Control

@onready var resource_label := %ResourceValue
@onready var generate_button := %GenerateButton
@onready var assign_button := %AssignButton

func _ready() -> void:
    generate_button.pressed.connect(_on_generate_pressed)
    assign_button.pressed.connect(_on_assign_pressed)
    SignalBus.resource_generated.connect(_on_resource_changed)
    SignalBus.resource_spent.connect(_on_resource_changed)
    SignalBus.locale_changed.connect(_refresh_text)
    _refresh_text(SaveFile.settings.get("locale", Locale.default_locale))
    _refresh_resource_label()
    SignalBus.main_ready.emit()

func bootstrap(_data := {}) -> void:
    # Called by Scene autoload once the node is instantiated.
    pass

func _refresh_text(_locale := "") -> void:
    %Title.text = Locale.tr_key("ui.title")
    generate_button.text = Locale.tr_key("ui.generate")
    assign_button.text = Locale.tr_key("ui.assign")

func _refresh_resource_label() -> void:
    var amount := SaveFile.resources.get("example", 0)
    resource_label.text = "Example resource: %d" % amount

func _on_generate_pressed() -> void:
    SaveFile.mutate_resource("example", 1)

func _on_assign_pressed() -> void:
    SaveFile.assign_worker("starter", "example_generator")

func _on_resource_changed(_id: String, _amount: int) -> void:
    _refresh_resource_label()
