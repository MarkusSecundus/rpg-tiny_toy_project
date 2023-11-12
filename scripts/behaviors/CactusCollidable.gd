extends ICollidable
class_name CactusCollidable

@export var damage: float;

func do_collide(other: Node)-> void:
	var damageable := NodeUtils.get_child_of_type(other, IDamageable) as IDamageable;
	if !damageable: return;
	
	print("Damaged the player '{0}' for {1} dmg".format([other, damage]))
	damageable.do_damage(damage)
