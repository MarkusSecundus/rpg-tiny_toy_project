extends MelleeWeaponBase


func _process(delta: float) -> void:
	if !is_active: return;
	super._process(delta);
	if _currently_attacking_set.is_empty(): return
	if _time_from_last_attack >= interval_between_attacks:
		attack_all();
