extends Node
class_name IRespawnable

func _ready() -> void: InterfaceUtils.report_interface_instantiated_error(self, IRespawnable);

func set_spawn_point(position: Node2D)->void: InterfaceUtils.report_not_implemented_error(set_spawn_point);

func do_respawn()->void: InterfaceUtils.report_not_implemented_error(do_respawn);
