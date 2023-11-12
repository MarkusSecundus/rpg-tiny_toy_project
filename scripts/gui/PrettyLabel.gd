extends CanvasLayer
class_name PrettyLabel

@export var text: String:
	get: return _label.text;
	set(value): _label.text = value; 

var _label : Label:
	get: return $TextureRect/Label



func set_text(text: String)->void:
	self.text = text;
