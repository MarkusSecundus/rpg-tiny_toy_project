extends Area2D
class_name MelleeWeaponBase

@export var is_active: bool = true;
@export var damage: float = 10.0;
@export var interval_between_attacks: float = 1.0;
@export var attack_animation : IAnimation;
@export var exclude_from_attack: Array[IDamageable];

func try_attack(target: IDamageable)->void:
	target.do_damage(damage);

func play_attack_animation(): 
	if attack_animation:
		attack_animation.play_animation();


var _is_on_right_side = true;
func set_facing(direction_x:float):
	var sgn = sign(direction_x);
	if sgn == 0: return;
	var right_side : bool = sign(direction_x)>0
	if _is_on_right_side == right_side: return;
	_is_on_right_side = right_side;
	position.x = -position.x;
	var sprite = $Sprite2D;
	sprite.flip_h = !sprite.flip_h; 


func should_attack(target: IDamageable)->bool: 
	return target.get_parent() != get_parent() && (!exclude_from_attack || exclude_from_attack.find(target) < 0)


var _time_from_last_attack : float;
func _process(delta: float) -> void:
	if !self.is_active: return;
	_time_from_last_attack += delta;

func try_attack_all(attack_anyway:bool=false)->bool:
	if !self.is_active: return false;

	var did_attack :bool = false;	
	for node in self.get_overlapping_areas(): 
		var damageable := _get_damageable(node);
		if damageable && should_attack(damageable): 
			did_attack = true;
			try_attack(damageable);
	for node in self.get_overlapping_bodies(): 
		var damageable := _get_damageable(node);
		if damageable && should_attack(damageable): 
			did_attack = true;
			try_attack(damageable);
	if !did_attack && !attack_anyway: return false
	_time_from_last_attack = 0.0;
	self.play_attack_animation();
	return did_attack

#func _on_entered(target: Node2D)->void:
#	var damageable = _get_damageable(target);
#	if damageable && should_attack(damageable):
#		_currently_attacking_set[damageable] = weakref(damageable);
#		
#func _on_exited(target: Node2D)->void:
#	var damageable = _get_damageable(target);
#	if damageable:
#		_currently_attacking_set.erase(damageable);
#
#func _on_area_entered(area: Area2D) -> void:_on_entered(area);
#func _on_body_entered(body: Node2D) -> void:_on_entered(body);
#
#func _on_area_exited(area: Area2D) -> void:_on_exited(area);
#func _on_body_exited(body: Node2D) -> void:_on_exited(body);

func _get_damageable(collider: Node2D)->IDamageable:
	return NodeUtils.get_child_of_type(collider, IDamageable) as IDamageable;
