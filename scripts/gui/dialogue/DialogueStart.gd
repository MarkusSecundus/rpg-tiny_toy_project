extends Node
class_name DialogueStart

@export var dialogue_root: IDialogue;


var is_active:bool = false;
var dialogue_is_running: bool = false;

var _label : PrettyLabel;

func _ready():
	_label = NodeUtils.get_child_of_type(self, PrettyLabel, true) as PrettyLabel;
	_label.hide()

func _unhandled_input(event):
	if event.is_action_pressed("Action") && is_active && !dialogue_is_running:
		dialogue_is_running = true
		dialogue_root.do_start(_on_dialogue_finished);
		

func _on_dialogue_finished(end_dialogue: IDialogue)->void:
	dialogue_is_running = false

func _on_area_entered(area):
	if area.is_in_group("Player"):
		_label.show()


func _on_area_exited(area):
	if area.is_in_group("Player"):
		_label.hide()
