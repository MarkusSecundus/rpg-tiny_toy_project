extends Node
class_name GridAligner

const TILE_SIZE := 16

func _ready() -> void:
	var p = self.get_parent();
	# align position to the middle of a tile
	p.position.x = int(p.position.x / TILE_SIZE) * TILE_SIZE
	p.position.y = int(p.position.y / TILE_SIZE) * TILE_SIZE
	p.position += Vector2.ONE * TILE_SIZE/2
