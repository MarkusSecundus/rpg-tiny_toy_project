extends DialogueCondition


@export var targets: Array[Node];
@export var signal_name: StringName;

var _counter_required:int;

func _ready():
	_counter_required = targets.size();
	for node in targets:
		var sgl := node.get(signal_name) as Signal;
		sgl.connect(_increment_counter)

var _counter :int= 0;
func _increment_counter()->void: 
	print("incremented counter");
	_counter += 1;

func condition()->bool: return (_counter >= _counter_required);
