extends IDialogue
class_name DialogueCondition

@export var on_true : IDialogue;
@export var on_false : IDialogue;

func _ready() -> void:
	super._ready();
	
func do_start(on_finished: Callable)->void:
	var next = on_true if condition() else on_false
	
	if next: next.do_start(on_finished);
	else: if on_finished: on_finished.call(self)


func condition()->bool: return InterfaceUtils.report_not_implemented_error(condition);
