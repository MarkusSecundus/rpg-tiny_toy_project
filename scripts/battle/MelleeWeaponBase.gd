extends Area2D
class_name MelleeWeaponBase

@export var is_active: bool = true;
@export var damage: float = 10.0;
@export var interval_between_attacks: float = 1.0;
@export var attack_animation : IAnimation;
@export var exclude_from_attack: Array[IDamageable];
@export var autoupdate_facing: bool = true;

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


var _last_parent_position_x: float;
func _autoupdate_facing()->void:
	var current_x = get_parent().position.x;
	var direction = current_x - _last_parent_position_x;
	_last_parent_position_x = current_x;
	if !autoupdate_facing: return;
	set_facing(direction);

func should_attack(target: IDamageable)->bool: 
	return !exclude_from_attack || exclude_from_attack.find(target) < 0


var _currently_attacking_set = Dictionary();

var _time_from_last_attack : float;
func _process(delta: float) -> void:
	_autoupdate_facing();
	if !self.is_active: return;
	_time_from_last_attack += delta;

func attack_all()->void:
	if !self.is_active: return;
	_time_from_last_attack = 0.0;
	self.play_attack_animation();
	for weak in _currently_attacking_set.values():
		var ref = (weak as WeakRef).get_ref();
		if !ref:
			continue
		var damageable = ref as IDamageable
		try_attack(damageable);
	

func _on_entered(target: Node2D)->void:
	var damageable = _get_damageable(target);
	if damageable && should_attack(damageable):
		_currently_attacking_set[damageable] = weakref(damageable);#DatastructUtils.HASHSET_PLACEHOLDER_VALUE;
		
func _on_exited(target: Node2D)->void:
	var damageable = _get_damageable(target);
	if damageable:
		_currently_attacking_set.erase(damageable);

func _on_area_entered(area: Area2D) -> void:_on_entered(area);
func _on_body_entered(body: Node2D) -> void:_on_entered(body);

func _on_area_exited(area: Area2D) -> void:_on_exited(area);
func _on_body_exited(body: Node2D) -> void:_on_exited(body);

func _get_damageable(collider: Node2D)->IDamageable:
	return NodeUtils.get_child_of_type(collider, IDamageable) as IDamageable;
