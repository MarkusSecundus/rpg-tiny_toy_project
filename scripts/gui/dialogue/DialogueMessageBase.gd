extends IDialogue
class_name DialogueMessageBase

@export var dialogue_box : PrettyLabel;
@export var message : String;
@export var seconds_per_character : float = 0.05;

var _on_finished_callback : Callable;

func _ready() -> void:
	if !dialogue_box: dialogue_box = NodeUtils.get_ancestor_component_of_type(self, PrettyLabel) as PrettyLabel;

func do_start(on_finished: Callable):
	if _on_finished_callback: printerr("This dialogue is already running!");
	_on_finished_callback = on_finished;
	dialogue_box.show();
	dialogue_box.display_text(message, func(_d):on_print_finished())
	
func _unhandled_input(event: InputEvent) -> void:
	if dialogue_box.displaying_is_in_progress():
		if event.is_action_pressed("Action"): 
			dialogue_box.display_rest()
	else:
		on_input(event);
	
func on_input(event: InputEvent)->void:  InterfaceUtils.report_not_implemented_error(on_input);
	
	
func on_print_finished()->void: InterfaceUtils.report_not_implemented_error(on_print_finished);

func start_next_action(next: IDialogue)->void:
	dialogue_box.hide();
	if next: 
		_on_finished_callback = Callable()
		next.do_start(_on_finished_callback)
	else: 
		dialogue_box.hide();
		_on_finished_callback.call(self);
		
