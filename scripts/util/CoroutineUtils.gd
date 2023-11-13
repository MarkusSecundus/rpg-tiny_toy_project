extends Object
class_name CoroutineUtils

static func wait_for_seconds(this: Node, seconds: float):
	return this.get_tree().create_timer(seconds).timeout;
