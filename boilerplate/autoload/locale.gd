extends Node

@export var default_locale := "en"
@export var translations := {
    "en": {
        "ui.title": "Service-Driven Boilerplate",
        "ui.generate": "Generate",
        "ui.assign": "Assign Worker"
    }
}

func _ready() -> void:
    set_locale(default_locale)

func set_locale(locale_code: String) -> void:
    if locale_code not in translations:
        push_warning("Locale %s not found" % locale_code)
        return
    TranslationServer.set_locale(locale_code)
    SaveFile.set_setting("locale", locale_code)
    SignalBus.locale_changed.emit(locale_code)

func tr_key(key: String, locale_code: String = "") -> String:
    var active := locale_code if locale_code != "" else TranslationServer.get_locale()
    var table := translations.get(active, translations.get(default_locale, {}))
    return table.get(key, key)
