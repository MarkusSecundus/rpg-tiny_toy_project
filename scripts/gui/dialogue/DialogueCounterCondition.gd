extends DialogueCondition
class_name DialogueCounterCondition

@export var counter: int = 0;
@export var expected: int;

func increment_counter()->void: 
	counter += 1

func condition()->bool: return counter >= expected;
