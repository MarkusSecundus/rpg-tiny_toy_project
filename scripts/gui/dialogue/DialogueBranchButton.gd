extends BaseButton
class_name DialogueBranchButton

@export_multiline var message: String = ".PLACEHOLDER.";
@export var next: IDialogue;
var base_branch : DialogueBranch;
func _ready() -> void:
	base_branch = NodeUtils.get_ancestor_of_type(self, DialogueBranch) as DialogueBranch;
	$Label.text = message;

func _on_pressed() -> void:
	base_branch.start_next_action(next);
