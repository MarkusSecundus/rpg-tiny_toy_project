extends Node
class_name DialogueStart

@export var dialogue_root: IDialogue;


var is_active:bool = false;
var dialogue_is_running: bool = false;

var _message_label : PrettyLabel;
var _dialogue_label : PrettyLabel;

func _ready():
	_message_label = $MessageLabel
	_dialogue_label = $DialogueLabel
	_message_label.hide()
	_dialogue_label.hide()

func _unhandled_input(event):
	if event.is_action_pressed("Action") && is_active && !dialogue_is_running:
		dialogue_is_running = true
		dialogue_root.do_start(_on_dialogue_finished);
		_dialogue_label.hide() 
		

func _on_dialogue_finished(end_dialogue: IDialogue)->void:
	dialogue_is_running = false

func _on_area_entered(area):
	if area.is_in_group("Player"):
		_message_label.show()


func _on_area_exited(area):
	if area.is_in_group("Player"):
		_message_label.hide()
