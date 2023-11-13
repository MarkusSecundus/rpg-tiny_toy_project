extends DialogueAction
class_name DialogueActionWithDelay

@export var delay_time: float = 1.0;
@export var should_consume_input: bool = true;

var _is_in_progress : bool = false
func action_on_complete(call_before_wait: Callable =Callable(), call_after_wait: Callable=Callable())->void:
	_is_in_progress = true
	if call_before_wait: call_before_wait.call();
	await CoroutineUtils.wait_for_seconds(self, delay_time);
	if call_after_wait: call_after_wait.call();
	_is_in_progress = false
	
func _input(event: InputEvent) -> void:
	if _is_in_progress && should_consume_input: 
		get_viewport().set_input_as_handled();

func _action_on_complete_is_awaitable()->bool: return true
