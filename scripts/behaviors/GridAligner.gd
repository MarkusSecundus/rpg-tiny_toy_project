extends Node
class_name GridAligner

const TILE_SIZE := 16

func _ready() -> void:
	var p = self.get_parent();
	# align position to the middle of a tile
	p.global_position.x = int(p.global_position.x / TILE_SIZE) * TILE_SIZE
	p.global_position.y = int(p.global_position.y / TILE_SIZE) * TILE_SIZE
	p.global_position += Vector2.ONE * TILE_SIZE/2
