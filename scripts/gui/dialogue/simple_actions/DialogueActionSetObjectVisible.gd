extends DialogueAction
#class_name DialogueActionSetObjectVisible

@export var target: Control;
@export var value_to_set: bool;

func action_on_complete()->void:
	if value_to_set:
		target.show();
	else:
		target.hide();
