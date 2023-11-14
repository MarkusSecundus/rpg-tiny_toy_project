extends Node


const MAX_HEALTH = 100

var health : float = 100
var coins :int = 0

var player_object : PlayerBehavior;
func get_player_object()->PlayerBehavior:return player_object;

func increase_health(value: int):
	health = clamp(health + value, 0, MAX_HEALTH)
	HUD.update_health(self);

func decrease_health(value: int):
	health = clamp(health - value, 0, MAX_HEALTH)
	HUD.update_health(self)
	
func add_coins(value: int):
	coins = max(coins + value, 0);
	HUD.update_coins(self)


var _teleport_target_identifier : String;

func on_player_object_destroyed(player: PlayerBehavior):
	if player != player_object: printerr("Player object somehow changed during the scene!");
	

func init_player_on_scene_load(player: PlayerBehavior):
	player_object = player;
	var target = TeleportTarget.get_teleport_target(_teleport_target_identifier);
	if target: player.global_position = target.global_position;
	set_weapon_availability(_current_weapon_availability);

var _current_weapon_availability: bool = false;
func set_weapon_availability(available: bool)->void:
	_current_weapon_availability = available;
	player_object._set_weapon_availability(available);

func set_movement_animation_policy(index: int)->void:
	current_movement_animation_policy = [
		PlayerBehavior._MOVE_ANIMATION_POLICY_SIMPLE, 
		PlayerBehavior._MOVE_ANIMATION_POLICY_TWEENED, 
		PlayerBehavior._MOVE_ANIMATION_POLICY_ANIMATED
	][index];

var current_movement_animation_policy : Callable = PlayerBehavior._MOVE_ANIMATION_POLICY_TWEENED;
