extends Area2D
class_name PlayerBehavior

@export var speed: float = 4
signal moved

const TILE_SIZE := 16

const inputs := {
	"Left": Vector2.LEFT,
	"Right": Vector2.RIGHT,
	"Up": Vector2.UP,
	"Down": Vector2.DOWN
}

var last_dir = Vector2.ZERO
var last_action = ""


var _raycaster : RayCast2D:
	get: return $RayCast2D;
var _move_timer: Timer:
	get: return $MoveTimer;
var _weapon: MelleeWeaponBase:
	get: return $Weapon;

func _ready():
	# set timer interval according to the speed
	_move_timer.wait_time = 1.0/speed
	actual_position = position;

func _enter_tree() -> void:
	PlayerState.init_player_on_scene_load(self);
	
func _exit_tree() -> void:
	PlayerState.on_player_object_destroyed(self);

func _unhandled_input(event):
	for action in inputs:
		if event.is_action_pressed(action):
			var dir = inputs[action]
			if try_move_tile(dir):
				# repeat the action in fixed intervals, if it is still pressed
				last_action = action
				last_dir = dir
				_move_timer.start()

func set_actual_global_position(global_position: Vector2)->void:
	self.global_position = global_position
	self.actual_position = position;

func _update_weapon_direction(move_direction: Vector2):
	if move_direction.x > 0:_weapon.set_facing(true);
	elif move_direction.x < 0:_weapon.set_facing(false);

var actual_position : Vector2;
func perform_tile_move_(direction: Vector2):
	actual_position += direction * TILE_SIZE; 
	PlayerState.current_movement_animation_policy.call(self, actual_position);
	moved.emit()

func try_move_tile(direction: Vector2):
	_update_weapon_direction(direction);
	_raycaster.position = actual_position - self.position;
	_raycaster.target_position = direction * TILE_SIZE
	_raycaster.force_raycast_update()
	if !_raycaster.is_colliding():
		perform_tile_move_(direction);
		return true
	
	var other = _raycaster.get_collider();
	var collidable = NodeUtils.get_child_of_type(other, ICollidable) as ICollidable;
	if collidable: 
		collidable.do_collide(self);
		if collidable.is_trigger():
			perform_tile_move_(direction);
			return true;
	
	return false

func _on_MoveTimer_timeout():
	if Input.is_action_pressed(last_action):
		if try_move_tile(last_dir):  # do the same move as the last time
			return
	# reset
	last_action = ""
	last_dir = Vector2.ZERO
	_move_timer.stop()

func _set_weapon_availability(available: bool)->void:
	var weapon := $Weapon as MelleeWeaponBase;
	weapon.is_active = available;
	if available:weapon.show();
	else: weapon.hide();

static func _MOVE_ANIMATION_POLICY_SIMPLE(this: PlayerBehavior, target_position: Vector2)->void:
	this.position = target_position;

@export var movement_animation_speed_modifier : float = 1.0;

var _current_movement_tween : Tween;
static func _MOVE_ANIMATION_POLICY_TWEENED(this: PlayerBehavior, target_position: Vector2)->void:
	if this._current_movement_tween && this._current_movement_tween.is_running(): 
		this._current_movement_tween.stop();
	this._current_movement_tween = this.create_tween();
	this._current_movement_tween.tween_property(this, "position", this.actual_position, 1.0*this.movement_animation_speed_modifier/this.speed)		
	this._current_movement_tween.set_ease(Tween.EASE_OUT_IN);
	this._current_movement_tween.set_trans(Tween.TRANS_ELASTIC);
	
static func _MOVE_ANIMATION_POLICY_ANIMATED(this: PlayerBehavior, target_position: Vector2)->void:
	pass
