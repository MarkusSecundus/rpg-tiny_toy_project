extends Node
class_name CameraEffects

@export var cam : Camera2D;

@export var shake_scale: float = 10;
@export var shake_duration: float = 0.4;
@export var shake_times: int = 3;

func _ready() -> void:
	if !cam: cam = NodeUtils.get_ancestor_of_type(self, Camera2D);

func do_shake_effect(intensity: float):
	var tween:= create_tween();
	var shake_scale := self.shake_scale*intensity;
	var shake_duration := self.shake_duration;
	var shake_times := self.shake_times;
	for i in range(shake_times):
		var target_location = Vector2(
			randf_range(-shake_scale, +shake_scale),
			randf_range(-shake_scale, +shake_scale)
		)
		tween.tween_property(cam, "offset", target_location, shake_duration / (shake_times +1))
	tween.tween_property(cam, "offset", Vector2.ZERO, shake_duration / (shake_times +1));
