extends DialogueAction
#class_name DialogueActionSetSimpleCondition

@export var target: DialogueConditionSimple;
@export var value_to_set: bool;

var target_weakref : WeakRef;
func _ready() -> void:
	super._ready();
	target_weakref = weakref(target);

func action_on_complete()->void:
	if target_weakref.get_ref():
		target.is_switched_on = value_to_set;
