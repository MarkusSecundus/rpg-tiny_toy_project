extends IDialogue
class_name DialogueAction

@export var next : IDialogue;

signal on_complete();

func _ready() -> void:
	super._ready();
	
func do_start(on_finished: Callable)->void:
	var awaitable = action_on_complete();
	if awaitable: await awaitable
	on_complete.emit();
	if next: next.do_start(on_finished);
	else: on_finished.call(self)


func action_on_complete(): pass
