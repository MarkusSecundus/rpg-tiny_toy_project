extends Node
class_name ICollidable


func _ready() -> void: InterfaceUtils.report_interface_instantiated_error(self, ICollidable);

func do_collide(other: Node)->void: InterfaceUtils.report_not_implemented_error(do_collide);

func is_trigger()->bool: return InterfaceUtils.report_not_implemented_error(is_trigger);
