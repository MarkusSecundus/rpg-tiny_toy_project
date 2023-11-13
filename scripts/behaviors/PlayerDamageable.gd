extends IDamageable
class_name PlayerDamageable

@export var red_blink_color: Color = Color.RED;
@export var red_blink_seconds: float = 0.2;

var _spawn_point: Node2D ;

func do_damage(dmg: float) -> void:
	_do_screenshake();
	_do_blink_red();
	PlayerState.decrease_health(dmg);
	if PlayerState.health <= 0:
		_do_die();


func _do_screenshake()->void:
	var camera_effects = NodeUtils.get_child_of_type(get_viewport().get_camera_2d(), CameraEffects) as CameraEffects;
	if !camera_effects: return;
	camera_effects.do_shake_effect(1.0);

var _is_blinking_red: bool = false;
func _do_blink_red()->void:
	if _is_blinking_red: return;
	_is_blinking_red = true;
	var sprite = NodeUtils.get_sibling_of_type(self, Sprite2D) as Sprite2D;
	if !sprite: return
	
	var original_color = sprite.modulate;
	sprite.modulate = red_blink_color;
	await CoroutineUtils.wait_for_seconds(self, red_blink_seconds);
	sprite.modulate = original_color;
	_is_blinking_red = false;

func _do_die()->void:
	pass
