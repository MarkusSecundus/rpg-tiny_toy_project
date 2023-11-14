extends IDialogue
class_name DialogueMessageBase

var dialogue_box : PrettyLabel;
@export var speaker_name : String = "";
@export_multiline var message : String;

var _is_running: bool = false;
var _on_finished_callback : Callable;

func _ready() -> void:
	if !dialogue_box: dialogue_box = _lookup_dialogue_box();

func do_start(on_finished: Callable):
	if _is_running: 
		printerr("This dialogue is already running!");
	_is_running = true;
	_on_finished_callback = on_finished;
	dialogue_box.show();
	dialogue_box.display_text(message, func(_d):on_print_finished(), speaker_name)
	
	
func _unhandled_input(event: InputEvent) -> void:
	if !_is_running: return;
	if event is InputEventKey: get_viewport().set_input_as_handled();
	if dialogue_box && dialogue_box.displaying_is_in_progress():
		if event.is_action_pressed("Action"):
			dialogue_box.display_rest()
	else:
		on_input(event);
	
func on_input(event: InputEvent)->void:  InterfaceUtils.report_not_implemented_error(on_input);
	
	
func on_print_finished()->void: InterfaceUtils.report_not_implemented_error(on_print_finished);

func start_next_action(next: IDialogue)->void:
	_is_running = false;
	dialogue_box.hide();
	if next: 
		var callback = _on_finished_callback;
		_on_finished_callback = Callable();
		next.do_start(callback)
	else: 
		dialogue_box.hide();
		await get_tree().create_timer(0.3).timeout
		if _on_finished_callback: _on_finished_callback.call(self);
		

func _lookup_dialogue_box()->PrettyLabel:
	var parent_dialogue_start := NodeUtils.get_ancestor_of_type(self, DialogueStart) as DialogueStart;
	if parent_dialogue_start: 
		return parent_dialogue_start._dialogue_label;
	return NodeUtils.get_ancestor_component_of_type(self, PrettyLabel) as PrettyLabel;
