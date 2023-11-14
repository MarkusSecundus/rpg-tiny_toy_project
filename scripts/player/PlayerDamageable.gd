extends DamageableBase
class_name PlayerDamageable

var _spawn_point: Node2D ; 
var _respawnable: IRespawnable;

func get_health()-> float: return PlayerState.health;
func set_health(value: float)->void: PlayerState.decrease_health(PlayerState.health - value);

func _ready() -> void:
	super._ready();
	_respawnable = NodeUtils.get_sibling_of_type(self, IRespawnable, NodeUtils.LOOKUP_FLAGS.REQUIRED) as IRespawnable;

func do_hurt_effect()->void:
	super.do_hurt_effect();
	_do_screenshake();

func _do_screenshake()->void:
	var camera_effects = NodeUtils.get_child_of_type(get_viewport().get_camera_2d(), CameraEffects) as CameraEffects;
	if !camera_effects: return;
	camera_effects.do_shake_effect(1.0);

func on_death()->void:
	print("player just died!");
	_respawnable.do_respawn();
