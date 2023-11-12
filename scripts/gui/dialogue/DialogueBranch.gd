extends DialogueMessageBase
class_name DialogueBranch

@export var messages: Array[String];
@export var options: Array[IDialogue];

func _ready() -> void:
	super._ready();

func do_start():
	pass


