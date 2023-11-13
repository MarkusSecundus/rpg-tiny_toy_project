extends IAnimation

@export var particles: GPUParticles2D;
@export var should_hide_self: bool = false;


func play_animation(): 
	EffectsUtils.do_particles_one_shot(particles);

func is_avaitable()->bool: return false
