extends IDialogue
class_name DialogueRandomChoice

var options: Array;
func _ready() -> void: 
	options = NodeUtils.get_children_of_type(self, IDialogue);

func do_start(on_finished: Callable)->void: 
	if options.size() <= 0:
		if on_finished: on_finished.call(self);
		return;
	var choice_index = randi_range(0, options.size()-1);
	var chosen = options[choice_index]
	chosen.do_start(on_finished)

