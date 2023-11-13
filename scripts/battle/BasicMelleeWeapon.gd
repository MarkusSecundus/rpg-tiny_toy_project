extends Area2D

@export var damage: float = 10.0;
@export var exclude_from_attack: Array[IDamageable];

func try_attack(target: IDamageable)->void:
	print("{0} attacking IDamageable {1}".format([self.name, target.name]));
	target.do_damage(damage);

func play_attack_animation(): pass

func should_attack(target: IDamageable)->bool: 
	return !exclude_from_attack || exclude_from_attack.find(target) < 0



func _on_entered(target: Node2D)->void:
	print("something entered! {0}".format([target.name]));
	var damageable = NodeUtils.get_child_of_type(target, IDamageable) as IDamageable;
	if damageable && should_attack(damageable):
		try_attack(damageable);
func _on_area_entered(area: Area2D) -> void:_on_entered(area);
func _on_body_entered(body: Node2D) -> void:_on_entered(body);
