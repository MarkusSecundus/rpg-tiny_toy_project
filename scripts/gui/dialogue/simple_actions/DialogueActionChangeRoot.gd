extends DialogueAction

@export var new_root: IDialogue;
@export_multiline var new_message: String;
@export var dialogue_object: DialogueStart;

func action_on_complete()->void:
	var root = dialogue_object if dialogue_object else NodeUtils.get_ancestor_of_type(self, DialogueStart) as DialogueStart
	if new_root: root.dialogue_root = new_root;
	if new_message && new_message != "": root.message = new_message;
	
