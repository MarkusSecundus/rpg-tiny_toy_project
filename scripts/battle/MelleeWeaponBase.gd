extends Area2D
class_name MelleeWeaponBase

@export var damage: float = 10.0;
@export var interval_between_attacks: float = 1.0;
@export var attack_animation : IAnimation;
@export var exclude_from_attack: Array[IDamageable];

func try_attack(target: IDamageable)->void:
	target.do_damage(damage);

func play_attack_animation(): 
	if attack_animation:
		attack_animation.play_animation();

func should_attack(target: IDamageable)->bool: 
	return !exclude_from_attack || exclude_from_attack.find(target) < 0


var _currently_attacking_set = Dictionary();

var _time_from_last_attack : float;
func _process(delta: float) -> void:
	_time_from_last_attack += delta;

func attack_all()->void:
	_time_from_last_attack = 0.0;
	self.play_attack_animation();
	var invalid_refs = null
	for weak in _currently_attacking_set:
		var ref = (weak as WeakRef).get_ref();
		if !ref: 
			invalid_refs = DatastructUtils.add_to_list(invalid_refs, weak);
			continue
		var damageable = ref as IDamageable
		try_attack(damageable);
	if invalid_refs:
		for invalid in invalid_refs:
			print("removing invalid weakref {0}".format([invalid]));
			_currently_attacking_set.erase(invalid);
	

func _on_entered(target: Node2D)->void:
	var damageable = NodeUtils.get_child_of_type(target, IDamageable) as IDamageable;
	if damageable && should_attack(damageable):
		_currently_attacking_set[weakref(damageable)] = "fdsfd"#DatastructUtils.HASHSET_PLACEHOLDER_VALUE;
		
func _on_exited(target: Node2D)->void:
	var damageable = NodeUtils.get_child_of_type(target, IDamageable) as IDamageable;
	if damageable:
		_currently_attacking_set.erase(weakref(damageable));

func _on_area_entered(area: Area2D) -> void:_on_entered(area);
func _on_body_entered(body: Node2D) -> void:_on_entered(body);

func _on_area_exited(area: Area2D) -> void:_on_exited(area);
func _on_body_exited(body: Node2D) -> void:_on_exited(body);
