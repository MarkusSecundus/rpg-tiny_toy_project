extends Node2D
class_name IAnimation

func _ready() -> void: InterfaceUtils.report_interface_instantiated_error(self, IAnimation);

func play_animation(): return InterfaceUtils.report_not_implemented_error(play_animation);

func is_avaitable()->bool: return InterfaceUtils.report_not_implemented_error(is_avaitable); 
