extends DialogueMessageBase
class_name DialogueMessage

@export var next : IDialogue;

func _ready() -> void:
	super._ready();

func do_start():
	super.do_start();
	if next: next.do_start();

