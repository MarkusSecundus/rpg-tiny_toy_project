extends DamageableBase

@export var max_health: float = 20;

var _health: float;
func set_health(value: float)->void:_health = value  
func get_health()->float: return _health;

func _ready() -> void:
	super._ready();
	_health = max_health;
	
func on_death()->void:
	print("{0} died!".format([name]))
	self.get_parent().queue_free();
