extends TileMapLayer

var mouse_grid: Vector2i
var mouse_gp: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mp = get_global_mouse_position()
	mouse_grid = global_to_grid(mp)
	mouse_gp = grid_to_global(mouse_grid)
	
	
func global_to_grid(pos: Vector2) -> Vector2i:
	var grid_pos = local_to_map(pos)
	grid_pos.x += 8
	grid_pos.y = -grid_pos.y + 3
	
	if grid_pos.x > 11 or grid_pos.x < 0 or grid_pos.y > 7 or grid_pos.y < 0: return Vector2i(-1000, -1000)
	
	return grid_pos

func grid_to_global(grid_pos: Vector2i) -> Vector2:
	var local_map_pos = Vector2i(grid_pos.x - 8, 3 - grid_pos.y)
	return map_to_local(local_map_pos)
