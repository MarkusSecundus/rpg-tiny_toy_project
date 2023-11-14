extends DialogueActionDelayed

@export var available: bool = true;
@export var particles: GPUParticles2D;



func action_on_complete(call_before_wait: Callable =Callable(), call_after_wait: Callable=Callable()):
	await super.action_on_complete(_perform_action_on_complete)

func _perform_action_on_complete():
	PlayerState.set_weapon_availability(available);
	EffectsUtils.do_particles_one_shot(particles);
	
	
