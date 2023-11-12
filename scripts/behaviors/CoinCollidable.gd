extends ICollidable
class_name CoinCollidable

@export var value: int;

func do_collide(other: Node)-> void:
	PlayerState.add_coins(value);
	print("Player picked a coin with value {0}".format([value]));
	self.get_parent().queue_free();


func is_trigger()->bool: return true;
