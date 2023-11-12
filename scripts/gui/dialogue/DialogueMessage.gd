extends DialogueMessageBase
class_name DialogueMessage

@export var next : IDialogue;

func _ready() -> void:
	super._ready();


func on_input(event: InputEvent)->void:
	if event.is_action_pressed("Action"):
		start_next_action(next)

func do_start():
	super.do_start();

