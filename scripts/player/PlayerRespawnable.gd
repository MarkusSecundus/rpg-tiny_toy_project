extends IRespawnable

@export var respawn_cost: int = 1;
@export_multiline var respawn_message_format: String = "Respawned.\nCost was {0} coins";

var _spawn_point: Vector2;
var player : PlayerBehavior;

func _ready() -> void: 
	player = NodeUtils.get_ancestor_of_type(self, PlayerBehavior, NodeUtils.LOOKUP_FLAGS.REQUIRED) as PlayerBehavior
	_spawn_point = player.global_position;

func set_spawn_point(position: Node2D)->void: 
	_spawn_point = position.global_position;

func do_respawn()->void:
	HUD.do_transition_animation(func():
		print("respawning on {0}".format([_spawn_point]))
		player.set_actual_global_position(_spawn_point);
		PlayerState.decrease_health(-PlayerState.MAX_HEALTH);
		var original_coins := PlayerState.coins;
		PlayerState.add_coins(-respawn_cost);
		var dialog := $DialogueMessage as DialogueMessage;
		dialog.message = respawn_message_format.format([original_coins - PlayerState.coins]);
		dialog.do_start(Callable())
	);
	
	
