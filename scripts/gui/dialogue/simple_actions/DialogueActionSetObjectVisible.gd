extends DialogueAction
#class_name DialogueActionSetObjectVisible

@export var target: Control;
@export var value_to_set: bool;

var target_weakref : WeakRef;
func _ready() -> void:
	super._ready();
	target_weakref = weakref(target);

func action_on_complete()->void:
	if !target_weakref.get_ref(): return;
	if value_to_set:
		target.show();
	else:
		target.hide();
