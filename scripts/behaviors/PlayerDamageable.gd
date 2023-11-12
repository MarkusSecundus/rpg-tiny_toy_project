extends IDamageable
class_name PlayerDamageable

func _do_screenshake()->void:
	var camera_effects = NodeUtils.get_child_of_type(get_viewport().get_camera_2d(), CameraEffects) as CameraEffects;
	if !camera_effects: return;
	camera_effects.do_shake_effect(1.0);

func do_damage(dmg: float) -> void:
	_do_screenshake();
	PlayerState.decrease_health(dmg);
