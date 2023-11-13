extends Node2D
class_name DialogueStart

@export var is_enabled: bool = true;
@export var dialogue_root: IDialogue;
@export_multiline var message : String;

var is_being_triggered:bool = false;
var dialogue_is_running: bool = false;

var _message_label : PrettyLabel:
	get: return $MessageLabel
var _dialogue_label : PrettyLabel:
	get: return $DialogueLabel

func _ready():
	_message_label.hide()
	_dialogue_label.hide()

func _unhandled_input(event):
	if !is_enabled: return
	if event.is_action_pressed("Action") && is_being_triggered && !dialogue_is_running:
		print("starting the dialogue")
		dialogue_is_running = true
		_message_label.hide();
		dialogue_root.do_start(_on_dialogue_finished); 
		

func _on_dialogue_finished(end_dialogue: IDialogue)->void:
	dialogue_is_running = false

func _on_Teleport_area_entered(area):
	if !is_enabled: return
	if area.is_in_group("Player"):
		_message_label.show();
		_message_label.display_text(message);
		is_being_triggered = true;


func _on_Teleport_area_exited(area):
	if area.is_in_group("Player"):
		_message_label.hide()
		is_being_triggered = false;
