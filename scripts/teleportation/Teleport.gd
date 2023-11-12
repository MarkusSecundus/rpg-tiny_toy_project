extends Area2D
class_name Teleport

@export var next_scene: String = "res://scenes/House.tscn"
@export var teleport_target: String = "";
@export var message: String = "Press SPACE to enter."


var is_active:bool:
	get: return !!activator_teleportable;
var activator_teleportable : ITeleportable;

func _ready():
	$CanvasLayer/Label.text = message
	$CanvasLayer/Label.hide()

func _unhandled_input(event):
	if event.is_action_pressed("Action") and is_active:
		activator_teleportable.prepare_for_teleport(self);
		get_tree().change_scene_to_file(next_scene)


func _on_Teleport_area_entered(area):
	if area.is_in_group("Player"):
		$CanvasLayer/Label.show()
		activator_teleportable = NodeUtils.get_child_of_type(area, ITeleportable) as ITeleportable;


func _on_Teleport_area_exited(area):
	if area.is_in_group("Player"):
		$CanvasLayer/Label.hide()
		activator_teleportable = null;
