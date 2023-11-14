extends IDamageable
class_name DamageableBase

@export var red_blink_color: Color = Color.RED;
@export var red_blink_seconds: float = 0.2;

var sprite: Sprite2D;


func _ready() -> void:
	super._ready();
	InterfaceUtils.report_interface_instantiated_error(self, DamageableBase);
	sprite = NodeUtils.get_sibling_of_type(self, Sprite2D, NodeUtils.LOOKUP_FLAGS.RECURSIVE) as Sprite2D;

func do_damage(dmg: float) -> void:
	print("{0} damaged for {1}".format([get_parent().name, dmg]))
	self.health -= dmg
	if dmg > 0.0:
		do_hurt_effect();
	if self.health <= 0.0:
		do_die();

func do_die():
	self.on_should_die.emit(self);

func do_hurt_effect()->void:
	_do_blink_red();

var _is_blinking_red: bool = false;
func _do_blink_red()->void:
	if _is_blinking_red || !sprite: return;
	_is_blinking_red = true;
	
	var original_color = sprite.modulate;
	sprite.modulate = red_blink_color;
	await CoroutineUtils.wait_for_seconds(self, red_blink_seconds);
	sprite.modulate = original_color;
	_is_blinking_red = false;
