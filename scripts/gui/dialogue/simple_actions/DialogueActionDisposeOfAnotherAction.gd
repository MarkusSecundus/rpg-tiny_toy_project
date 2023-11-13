extends DialogueAction


@export var to_dispose: DialogueAction;



func action_on_complete():
	if to_dispose:
		var original_next = to_dispose.next
		to_dispose.set_script(DialogueActionEmpty)
		to_dispose.next = original_next;
