extends IRespawnable


@export var respawn_cost: int = 1;

func _ready() -> void: pass


var spawn_point: Node2D;
func set_spawn_point(position: Node2D)->void: 
	spawn_point = position;

func do_respawn()->void:
	
	pass
