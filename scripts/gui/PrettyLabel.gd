extends CanvasLayer
class_name PrettyLabel

@export var seconds_per_char: float = 0.0;
@export var ease_type: Tween.EaseType = Tween.EASE_IN;

var _label : Label:
	get: return $TextureRect/Label

var _text_to_set : String;
var _displayed_text_length: int:
	get: return _displayed_text_length
	set(value):
		_displayed_text_length = value
		_label.text = _text_to_set.substr(0, value)


func display_text(text: String)->void:
	_stop_tween();
	self._text_to_set = text
	if seconds_per_char <= 0.0:
		_displayed_text_length = _text_to_set.length();
		return
	_displayed_text_length = 0;
	_tw = create_tween();
	_tw.tween_property(self, "_displayed_text_length", text.length(), text.length()*seconds_per_char);
	_tw.set_ease(ease_type)

func display_rest()->void:
	_stop_tween();
	_displayed_text_length = _text_to_set.length();
	
func is_finished_displaying()->bool: return !(_tw && _tw.is_running());

func clear()->void:
	_stop_tween();
	_label.text = "";


var _tw : Tween;
func _stop_tween()->void:
	if !is_finished_displaying(): _tw.stop()
