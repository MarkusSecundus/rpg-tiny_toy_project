extends Area2D
class_name Teleport

@export var next_scene: String = "res://scenes/House.tscn"
@export var teleport_target: String = "";
@export var message: String = "Press SPACE to enter."


var is_active:bool:
	get: return !!activator_teleportable;
var activator_teleportable : ITeleportable;

var _label : PrettyLabel;

func _ready():
	_label = NodeUtils.get_child_of_type(self, PrettyLabel, NodeUtils.LOOKUP_FLAGS.RECURSIVE) as PrettyLabel;
	_label.display_text(message)
	_label.hide()

func _unhandled_input(event):
	if event.is_action_pressed("Action") and is_active:
		activator_teleportable.prepare_for_teleport(self);
		HUD.do_transition_animation(func ():
			get_tree().change_scene_to_file(next_scene)
		);
		


func _on_Teleport_area_entered(area:Area2D):
	if area.is_in_group("Player"):
		_label.show()
		activator_teleportable = NodeUtils.get_child_of_type(area, ITeleportable) as ITeleportable;


func _on_Teleport_area_exited(area:Area2D):
	if area.is_in_group("Player"):
		_label.hide()
		activator_teleportable = null;
