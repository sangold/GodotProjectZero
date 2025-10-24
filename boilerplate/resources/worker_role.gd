extends Resource
class_name WorkerRole

@export var id := ""
@export var display_name := ""
@export var description := ""
@export var allowed_generators: Array[String] = []

func can_assign(generator_id: String) -> bool:
    return allowed_generators.has(generator_id)
