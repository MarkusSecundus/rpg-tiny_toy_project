extends MelleeWeaponBase


func _process(delta: float) -> void:
	if !self.is_active: return;
	super._process(delta);
	if _time_from_last_attack >= interval_between_attacks:
		try_attack_all();
