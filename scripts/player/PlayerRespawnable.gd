extends IRespawnable

@export var respawn_cost: int = 1;

var _spawn_point: Vector2;
func set_spawn_point(position: Node2D)->void:
	self._spawn_point = position.position;

func do_respawn()->void: 
	print("respawning on {0}".format([_spawn_point]))
