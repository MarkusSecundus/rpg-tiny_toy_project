extends IDamageable
class_name PlayerDamageable

var _spawn_point: Node2D ;

func do_damage(dmg: float) -> void:
	_do_screenshake();
	PlayerState.decrease_health(dmg);
	if PlayerState.health <= 0:
		_do_respawn();


func _do_screenshake()->void:
	var camera_effects = NodeUtils.get_child_of_type(get_viewport().get_camera_2d(), CameraEffects) as CameraEffects;
	if !camera_effects: return;
	camera_effects.do_shake_effect(1.0);


func _do_respawn()->void:
	pass
