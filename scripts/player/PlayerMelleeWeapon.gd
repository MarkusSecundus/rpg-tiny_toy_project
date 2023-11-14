extends MelleeWeaponBase

func _unhandled_input(event: InputEvent) -> void:
	if !is_active: return;
	if _time_from_last_attack >= interval_between_attacks && event.is_action_pressed("Attack"):
		attack_all();
