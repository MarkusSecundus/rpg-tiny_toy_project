extends DialogueActionWithDelay

@export var policy_index: int;
@export var particles: GPUParticles2D;

func action_on_complete(call_before_wait: Callable =Callable(), call_after_wait: Callable=Callable()):
	await super.action_on_complete(_perform_action_on_complete)

func _perform_action_on_complete():
	PlayerState.set_movement_animation_policy(policy_index);
	if particles:
		particles.set_one_shot(true);
		particles.restart();
	
	
