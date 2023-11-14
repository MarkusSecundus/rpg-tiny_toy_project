extends Node
class_name IDamageable

var unique_id:int;

func _ready() -> void:
	unique_id = NodeUtils.get_unique_id(); 
	print("{0} got unique id {1}".format([name, unique_id]));
	InterfaceUtils.report_interface_instantiated_error(self, ICollidable)

func do_damage(dmg: float) -> void: InterfaceUtils.report_not_implemented_error(do_damage);

func on_death()->void: InterfaceUtils.report_not_implemented_error(on_death);


func get_health()->float: return InterfaceUtils.report_not_implemented_error(get_health);
func set_health(value: float)->void: InterfaceUtils.report_not_implemented_error(get_health);
var health: float: 
	get = get_health,
	set = set_health
