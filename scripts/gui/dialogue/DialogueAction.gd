extends IDialogue
class_name DialogueAction

@export var next : IDialogue;

signal on_complete();

func _ready() -> void:
	super._ready();
	
func do_start(on_finished: Callable)->void:
	if _action_on_complete_is_awaitable():
		await action_on_complete();
	else:
		action_on_complete();
	on_complete.emit();
	if next: next.do_start(on_finished);
	else: if on_finished: on_finished.call(self)


func action_on_complete(): pass

func _action_on_complete_is_awaitable()->bool: return false;
