extends Sprite2D

@export var animation_curve : Curve;
@export var animation_duration: float = 1.0;

var is_enabled := true;

var _original_scale : Vector2;
func _ready() -> void:
	_original_scale = self.scale;

var stored_delta := 0.0;
func _process(delta: float) -> void:
	if !is_enabled: return;
	stored_delta += delta;
	stored_delta = fmod(stored_delta, animation_duration);
	var scale = animation_curve.sample(stored_delta / animation_duration);
	self.scale = (_original_scale * scale);
