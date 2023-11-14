extends DialogueMessageBase
class_name DialogueBranch

var self_canvas: CanvasLayer:
	get: return self as Node as CanvasLayer;

func _ready() -> void:
	super._ready();
	#self_canvas.hide();

func on_input(event: InputEvent)->void:pass

func on_print_finished()->void:
	self_canvas.show();

func start_next_action(next: IDialogue)->void:
	self_canvas.hide();
	super.start_next_action(next);
