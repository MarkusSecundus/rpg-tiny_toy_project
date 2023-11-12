extends IDialogue
class_name DialogueAction

@export var next : IDialogue;

signal on_complete();

func _ready() -> void:
	super._ready();
	
func do_start(on_finished: Callable)->void:
	on_complete.emit();
	if next: next.do_start(on_finished);
	else: on_finished.call(self)
