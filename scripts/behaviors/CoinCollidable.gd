extends ICollidable
class_name CoinCollidable

@export var value: int;

func do_collide(other: Node)-> void:
	PlayerState.add_coins(value);
	print("Player picked a coin with value {0}".format([value]));
	var sprite = get_parent().get_node("Sprite2D");
	var DEATH_DURATION = 0.4;
	sprite.is_enabled = false
	var tw = create_tween();
	tw.tween_property(sprite, "scale", Vector2.ZERO, DEATH_DURATION);
	tw.set_ease(Tween.EASE_OUT)
	tw.tween_callback(func (): self.get_parent().queue_free()).set_delay(DEATH_DURATION);
	


func is_trigger()->bool: return true;
