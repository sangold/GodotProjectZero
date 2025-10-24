extends Node

@export var root_scene_path := "res://scenes/main.tscn"

var _current: Node

func _ready() -> void:
    change_to(root_scene_path)

func change_to(path: String, data := {}) -> void:
    var packed := load(path)
    if packed == null:
        push_warning("Scene %s not found" % path)
        return
    var tree := get_tree()
    if tree == null:
        return
    var next := packed.instantiate()
    if _current and _current.get_parent():
        _current.queue_free()
    _current = next
    tree.root.add_child(next)
    if next.has_method("bootstrap"):
        next.call_deferred("bootstrap", data)

func reload() -> void:
    if _current == null:
        change_to(root_scene_path)
        return
    change_to(_current.scene_file_path)
