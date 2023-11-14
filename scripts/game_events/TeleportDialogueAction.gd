extends DialogueAction

@export var next_scene: String = "res://scenes/House.tscn"
@export var teleport_target: String = "";

func action_on_complete(): 
	PlayerState._teleport_target_identifier = teleport_target;
	HUD.do_transition_animation(func ():
		get_tree().change_scene_to_file(next_scene)
	);
