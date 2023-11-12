extends Node
class_name IDamageable

func _ready() -> void: InterfaceUtils.report_interface_instantiated_error(self, ICollidable)

func do_damage(dmg: float) -> void: InterfaceUtils.report_not_implemented_error(do_damage);
