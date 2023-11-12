extends CanvasLayer
class_name PrettyLabel

var _label : Label:
	get: return $TextureRect/Label

func set_text(text: String)->void:
	_label.text = text;
