extends IDialogue
class_name DialogueMessageBase

@export var dialogue_box : DialogueBox;
@export var message : String;
@export var seconds_per_character : float = 0.05;

func _ready() -> void:
	if !dialogue_box: dialogue_box = NodeUtils.get_ancestor_component_of_type(self, DialogueBox) as DialogueBox;

func do_start():
	pass

