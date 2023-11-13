extends DialogueAction

@export var spawn_point: Node2D;


func action_on_complete(): 
	var spawn_point = self.spawn_point
	if !spawn_point && (self as Node) is Node2D: 
		spawn_point = self as Node as Node2D; 
	var respawnable = NodeUtils.get_child_of_type(PlayerState.get_player_object(), IRespawnable, NodeUtils.LOOKUP_FLAGS.REQUIRED) as IRespawnable;
	respawnable.set_spawn_point(spawn_point);
