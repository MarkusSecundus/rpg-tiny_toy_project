extends Node


const MAX_HEALTH = 100

var health = 100
var coins = 0

var player_object : PlayerBehavior;

func increase_health(value: int):
	health = clamp(health + value, 0, MAX_HEALTH)
	HUD.update_health(self);

func decrease_health(value: int):
	health = clamp(health - value, 0, MAX_HEALTH)
	HUD.update_health(self)
	
func add_coins(value: int):
	coins += value
	HUD.update_coins(self)


var _last_player_positions := Dictionary();

func _get_current_scene_identifier()->String: return get_tree().current_scene.get_path(); 

func on_player_object_destroyed(player: PlayerBehavior):
	if player != player_object: printerr("Player object somehow changed during the scene!");
	
	_last_player_positions[_get_current_scene_identifier()] = player.position;
	

func init_player_on_scene_load(player: PlayerBehavior):
	player_object = player;
	var last_position = _last_player_positions.get(_get_current_scene_identifier());
	if last_position:
		player.position = last_position as Vector2;
	pass
