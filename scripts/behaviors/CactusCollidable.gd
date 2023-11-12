extends ICollidable
class_name CactusCollidable

@export var damage: float;

func do_collide(other: Node)-> void:
	var damageable := NodeUtils.get_child_of_type(other, IDamageable) as IDamageable;
	if !damageable: return;
	
	damageable.do_damage(damage)


func is_trigger()->bool: return false;
