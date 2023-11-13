extends CanvasLayer
class_name PrettyLabel

@export var seconds_per_char: float = 0.0;
@export var ease_type: Tween.EaseType = Tween.EASE_IN;

var _label : Label:
	get: return $TextureRect/Label
var _title_label : Label:
	get: return $TextureRect/TitleLabel

var _text_to_set : String;
var _displayed_text_length: int:
	get: return _displayed_text_length
	set(value):
		_displayed_text_length = value
		_label.text = _text_to_set.substr(0, value)


var _current_on_finish_callback : Callable;

func display_text(text: String, on_finished: Callable=Callable(), title:String="")->void:
	_stop_tween();
	self._current_on_finish_callback = on_finished;
	self._text_to_set = text
	
	if title.length()>0:_title_label.show()
	else: _title_label.hide();
	_title_label.text = title;
	
	if seconds_per_char <= 0.0:
		display_rest();
		return
	_displayed_text_length = 0;
	_tw = create_tween();
	var tween_duration = text.length()*seconds_per_char;
	_tw.tween_property(self, "_displayed_text_length", text.length(), tween_duration);
	_tw.set_ease(ease_type)
	_tw.tween_callback(_consume_on_finished_callback)#.set_delay(tween_duration)

func display_rest()->void:
	_stop_tween();
	_displayed_text_length = _text_to_set.length();
	_consume_on_finished_callback();
	
func displaying_is_in_progress()->bool: return _tw && _tw.is_running();

func clear()->void:
	_stop_tween();
	_label.text = "";


var _tw : Tween;
func _stop_tween()->void:
	if displaying_is_in_progress(): _tw.stop()
	
func _consume_on_finished_callback()->void:
	var to_call = _current_on_finish_callback;
	_current_on_finish_callback = Callable();
	if to_call: to_call.call(self);
