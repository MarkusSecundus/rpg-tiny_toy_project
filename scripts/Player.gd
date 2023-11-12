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

func _ready():
	print("player ready");
	# align position to the middle of a tile
	position.x = int(position.x / TILE_SIZE) * TILE_SIZE
	position.y = int(position.y / TILE_SIZE) * TILE_SIZE
	position += Vector2.ONE * TILE_SIZE/2
	# set timer interval according to the speed
	_move_timer.wait_time = 1.0/speed
	actual_position = position;

func _enter_tree() -> void:
	print("player enter tree");
	PlayerState.init_player_on_scene_load(self);
	
func _exit_tree() -> void:
	print("player exit tree");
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


var actual_position : Vector2;
var _current_move_animation_policy: Callable = _MOVE_ANIMATION_POLICY_TWEENED;
func perform_tile_move_(direction: Vector2):
	actual_position += direction * TILE_SIZE; 
	_current_move_animation_policy.call(actual_position);
	moved.emit()

func try_move_tile(direction: Vector2):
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

func _MOVE_ANIMATION_POLICY_SIMPLE(target_position: Vector2)->void:
	self.position = target_position;

@export var movement_animation_speed_modifier : float = 1.0;

var _current_movement_tween : Tween;
func _MOVE_ANIMATION_POLICY_TWEENED(target_position: Vector2)->void:
	if _current_movement_tween && _current_movement_tween.is_running(): 
		_current_movement_tween.stop();
	_current_movement_tween = create_tween();
	_current_movement_tween.tween_property(self, "position", actual_position, 1.0*movement_animation_speed_modifier/speed)		
	_current_movement_tween.set_ease(Tween.EASE_OUT_IN);
	_current_movement_tween.set_trans(Tween.TRANS_ELASTIC);
	
func _MOVE_ANIMATION_POLICY_ANIMATED(target_position: Vector2)->void:
	pass
