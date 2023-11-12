extends StaticBody2D


@export var message: String = ""

var _label : PrettyLabel;
func _ready():
	_label = NodeUtils.get_child_of_type(self, PrettyLabel) as PrettyLabel;
	_label.hide()

func _on_CloseArea_area_entered(area):
	if area.is_in_group("Player"):
		_label.display_text(message);
		_label.show()


func _on_CloseArea_area_exited(area):
	if area.is_in_group("Player"):
		_label.hide()
