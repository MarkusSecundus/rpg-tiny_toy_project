extends DialogueCondition
class_name DialogueConditionSimple

@export var is_switched_on: bool;


func condition()->bool: return is_switched_on;
