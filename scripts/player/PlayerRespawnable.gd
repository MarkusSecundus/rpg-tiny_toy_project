extends IRespawnable

@export var respawn_cost: int = 1;

var _spawn_point: Vector2;
var player : PlayerBehavior;

func _ready() -> void: 
	player = NodeUtils.get_ancestor_of_type(self, PlayerBehavior, NodeUtils.LOOKUP_FLAGS.REQUIRED) as PlayerBehavior
	_spawn_point = player.global_position;

func set_spawn_point(position: Node2D)->void: 
	_spawn_point = position.global_position;

func do_respawn()->void:
	print("respawning on {0}".format([_spawn_point]))
	player.set_actual_global_position(_spawn_point);
	PlayerState.decrease_health(-PlayerState.MAX_HEALTH)
	
