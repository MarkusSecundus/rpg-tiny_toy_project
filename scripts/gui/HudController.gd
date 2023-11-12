extends CanvasLayer
class_name HudController

@export var health_full_color : Color;
@export var health_empty_color : Color;
@export var health_color_descent_speed : float = 2.0;

var _coins_label: Label:
	get: return $PlayerStats/CoinsLabel;
var _healthbar: ProgressBar:
	get: return $PlayerStats/HealthBar;


var _healthbar_style_box := StyleBoxFlat.new();
func _ready() -> void:
	_health_setter = 1.0;
	_coins_setter = PlayerState.coins;
	_healthbar.add_theme_stylebox_override("fill",_healthbar_style_box);

var _health_setter: float:
	get: 
		return _health_setter;
	set(value): 
		_health_setter = value;
		_healthbar.set_as_ratio(value);
		_healthbar_style_box.bg_color = lerp(health_empty_color, health_full_color, pow(value, health_color_descent_speed));
		

var _coins_setter: float:
	get: 
		return _coins_setter;
	set(value): 
		_coins_setter = value;
		_coins_label.text = "Coins: {0}".format([value]);
		

var _health_tween : Tween;
var _coins_tween : Tween;

var tween_duration := 0.4;

func update_health(player_state: PlayerState): 
	if(_health_tween && _health_tween.is_running()): _health_tween.stop();
	_health_tween = self.create_tween();
	_health_tween.tween_property(self, "_health_setter", player_state.health*1.0/player_state.MAX_HEALTH, tween_duration);
	
func update_coins(player_state: PlayerState): 
	if(_coins_tween && _coins_tween.is_running()): _coins_tween.stop();
	_coins_tween = self.create_tween();
	_coins_tween.tween_property(self, "_coins_setter", PlayerState.coins as float, tween_duration);
