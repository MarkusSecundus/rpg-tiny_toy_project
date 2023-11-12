extends DialogueMessageBase
class_name DialogueMessage

@export var next : IDialogue;

func _ready() -> void:
	super._ready();


func on_input(event: InputEvent)->void:
	if event.is_action_pressed("Action"):
		print("starting next action")
		start_next_action(next)

func on_print_finished()->void: pass
