extends Node2D
class_name CameraFollowObject

@export var speed : float = 1.0;
@export var to_follow : Node2D;

func _process(delta: float) -> void:
	update_position_(delta);

func _ready():
	self.global_position = to_follow.global_position; 


func update_position_(delta: float) -> void:
	if to_follow:
		self.global_position = lerp(self.global_position, to_follow.global_position, clamp(0, 1, speed*delta));
