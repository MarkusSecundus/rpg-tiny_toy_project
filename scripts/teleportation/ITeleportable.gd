extends Node
class_name ITeleportable


func _ready() -> void: InterfaceUtils.report_interface_instantiated_error(self, ITeleportable);

func prepare_for_teleport(teleport: Teleport)->void: InterfaceUtils.report_not_implemented_error(prepare_for_teleport);
