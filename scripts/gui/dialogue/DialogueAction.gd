extends IDialogue
class_name DialogueAction

@export var next : IDialogue;

signal on_complete();

func _ready() -> void:
	super._ready();
	
func do_start()->void:
	on_complete.emit();
	if next: next.do_start();
