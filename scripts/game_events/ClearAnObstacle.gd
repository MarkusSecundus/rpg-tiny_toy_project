extends DialogueAction

@export var obstacle_to_clear: Node2D;
@export var camera_focus_point : Node2D;

@export var blink_seconds: float = 0.5;
@export var seconds_between_blink: float = 0.4;
@export var num_blinks: int = 2;
@export var buildup_seconds: float = 1.0;

@export var should_keep_target_alive: bool = false

var is_active:bool = false;
func action_on_complete():
	is_active = true
	
	var cam = get_viewport().get_camera_2d() as Node as CameraFollowObject;
	var original_follow = cam.to_follow;
	
	cam.to_follow = camera_focus_point
	await _wait_seconds(buildup_seconds)
	
	for i in range(num_blinks):
		obstacle_to_clear.hide();
		await _wait_seconds(blink_seconds);
		obstacle_to_clear.show();
		await _wait_seconds(seconds_between_blink)
	
	cam.to_follow = original_follow;
	if !should_keep_target_alive:
		obstacle_to_clear.queue_free();
	await _wait_seconds(buildup_seconds)
	is_active = false
	

func _action_on_complete_is_awaitable()->bool: return true;
	
func _wait_seconds(sec:float): return get_tree().create_timer(sec).timeout

func _input(event: InputEvent) -> void:
	if is_active:
		get_viewport().set_input_as_handled();
