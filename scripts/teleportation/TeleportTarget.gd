extends Node2D
class_name TeleportTarget

@export var identifier: String;

static var _teleport_target_map := Dictionary();

func _enter_tree() -> void:
	_teleport_target_map[identifier] = self;
func _exit_tree() -> void:
	_teleport_target_map.erase(identifier);

static func get_teleport_target(identifier: String)-> TeleportTarget:
	return _teleport_target_map.get(identifier) as TeleportTarget;
	#some_node.get_tree().root;
