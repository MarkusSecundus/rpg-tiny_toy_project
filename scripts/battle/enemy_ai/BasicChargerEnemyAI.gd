extends Node2D

@export var target_group: StringName;
@export var speed: float = 1.0;
@export var near_offsets: Array[Vector2] = [Vector2(Constants.TILE_SIZE, 0), Vector2(-Constants.TILE_SIZE, 0)]
@export var negligible_distance: float = 0.5;
@export var raycast_avoidance_multiplier: float = 0.1;

var _raycaster:RayCast2D:
	get: return $RayCast2D;
var _weapon:MelleeWeaponBase:
	get: return $Weapon;


signal on_death();






func _ready() -> void:
	pass


func _process(delta: float) -> void:
	var target := _get_nearest_enemy_position(self.global_position);
	var distance = (target - self.global_position)
	if distance.length() <= negligible_distance: return;
	var direction = distance.normalized();
	
	_perform_move(direction * speed, delta);


func do_die(this: IDamageable=null):
	on_death.emit();
	self.queue_free();
	


func _perform_move(offset: Vector2, delta: float)->void:
	if _weapon: _weapon.set_facing(offset.x);
	_raycaster.target_position = offset * raycast_avoidance_multiplier;
	_raycaster.force_raycast_update()
	if _raycaster.is_colliding(): return;
	self.position += offset * delta;

func _get_nearest_enemy(global_position: Vector2)->Node2D:
	var weak := DatastructUtils.find_min(_current_enemies.values(), 
		func(weak:WeakRef):
			var ref = weak.get_ref() as Node2D;
			if !ref: return INF;
			return global_position.distance_squared_to(ref.global_position);
	) as WeakRef;
	return weak.get_ref() if weak else null;

func _get_nearest_enemy_position(global_position: Vector2)->Vector2:
	var enemy := _get_nearest_enemy(global_position);
	if !enemy: return global_position;
	return enemy.global_position + DatastructUtils.find_min(near_offsets, 
		func(offset:Vector2):
			return global_position.distance_squared_to(enemy.global_position + offset);
	)

var _current_enemies := Dictionary();

func _enter_detection_zone(object: Node2D):
	if object.is_in_group(target_group):
		print("{0} entered detection zone of {1}".format([object.name, name]));
		_current_enemies[object] = weakref(object)
	
func _leave_detection_zone(object: Node2D):
	if object.is_in_group(target_group):
		print("{0} left detection zone of {1}".format([object.name, name]));
		_current_enemies.erase(object);
