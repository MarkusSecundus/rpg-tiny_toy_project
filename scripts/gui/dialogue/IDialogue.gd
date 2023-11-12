extends Node
class_name IDialogue

func _ready() -> void: InterfaceUtils.report_interface_instantiated_error(self, IDialogue);

func do_start(on_finished: Callable)->void: InterfaceUtils.report_not_implemented_error(do_start);
