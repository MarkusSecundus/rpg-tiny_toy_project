extends IAnimation

@export var duration_seconds: float = 1.0;
@export var rotation_deg: float;
@export var scale_change: Vector2 = Vector2.ONE;
@export var position_offset: Vector2 = Vector2.ZERO;


var _tw : Tween;
func play_animation(): 
	if _tw && _tw.is_running(): return
	var original_rotation := self.rotation_degrees;
	var original_scale := self.scale;
	var original_position = self.position;
	
	var rotation_deg := self.rotation_deg;
	var scale_change := self.scale_change;
	var position_offset := self.position_offset;
	var self_sprite:= self as Node as Sprite2D;
	if self_sprite && self_sprite.flip_h:
		rotation_deg = -rotation_deg;
		position_offset.x = -position_offset.x;
	
	var new_scale := Vector2(original_scale.x*scale_change.x, original_scale.y*scale_change.y);
	var segment_duration = duration_seconds/2;
	
	_tw = create_tween();
	_tw.tween_property(self, "rotation_degrees", original_rotation + rotation_deg, segment_duration);
	_tw.parallel().tween_property(self, "scale", new_scale, segment_duration);
	_tw.parallel().tween_property(self, "position", position + position_offset, segment_duration);
	
	_tw.tween_property(self, "rotation_degrees", original_rotation, segment_duration);
	_tw.parallel().tween_property(self, "scale", original_scale, segment_duration);
	_tw.parallel().tween_property(self, "position", position , segment_duration);
	


	
func is_avaitable()->bool: return false;
