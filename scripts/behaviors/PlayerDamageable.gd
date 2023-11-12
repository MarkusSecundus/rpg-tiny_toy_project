extends IDamageable
class_name PlayerDamageable

func do_damage(dmg: float) -> void:
	print("{0} got damaged for {1} hp".format([self.name, dmg]));
	PlayerState.decrease_health(dmg);
