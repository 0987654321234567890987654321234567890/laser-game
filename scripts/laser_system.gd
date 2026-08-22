extends Node2D

func trace_all_lasers(emitters: Array, grid: Array, grid_width: int, grid_height: int) -> Array:
	var all_paths = []
	for e in emitters:
		var dir = e.rotation_v2i()
		trace_laser(e.pos, dir, grid, grid_width, grid_height, all_paths, e.emitter_id, e.color_index)
	return all_paths
	
func trace_laser(start_pos: Vector2i, start_dir: Vector2i, grid: Array, grid_width: int, grid_height: int, all_paths: Array, emitter_id: int, color_index: int) -> void:
	var path = [start_pos]
	var dirs = [start_dir]
	
	var pos = start_pos
	var dir = start_dir
	
	while true:
		pos += dir
		if not _in_bounds(pos, grid_width, grid_height):
			break
			
		path.append(pos)
		dirs.append(dir)
		
		var piece = grid[pos.x][pos.y]
		if piece != null:
			match piece.type:
				-1: #target
					all_paths.append({"points": path, "dirs": dirs, "emitter_id": emitter_id, "color_index": color_index})
					return
				0:
					all_paths.append({"points": path, "dirs": dirs, "emitter_id": emitter_id, "color_index": color_index})
					return
				1: #mirror
					dir = _get_reflected_direction(dir, piece.rotation_state)
				2: #splitter
					var branch_dir = _get_reflected_direction(dir, piece.rotation_state)
					trace_laser(pos, branch_dir, grid, grid_width, grid_height, all_paths, emitter_id, color_index)
				-3:
					if not (piece.rotation_v2i() == dir or piece.rotation_v2i() == -dir):
						all_paths.append({"points": path, "dirs": dirs, "emitter_id": emitter_id, "color_index": color_index})
						return
				-4:
					all_paths.append({"points": path, "dirs": dirs, "emitter_id": emitter_id, "color_index": color_index})
					return
					
	all_paths.append({"points": path, "dirs": dirs, "emitter_id": emitter_id, "color_index": color_index})
	
func _in_bounds(pos: Vector2i, w: int, h: int) -> bool:
	return pos.x >= 0 and pos.x < w and pos.y >= 0 and pos.y < h
	
func _get_reflected_direction(dir: Vector2i, rotation_state: int) -> Vector2i:
	var effective_state = rotation_state%2
	if effective_state == 0:
		return Vector2i(-dir.y, -dir.x)
	else:
		return Vector2i(dir.y, dir.x)
		
func _get_perpendicular_direction(dir: Vector2i, rotation_state: int) -> Vector2i:
	return Vector2i(-dir.y, dir.x)

#this function was AI generated. review it later to actually understand it
func check_collisions(all_paths: Array, grid: Array) -> Array:
	var n = all_paths.size()
	var cutoff = []
	for p in all_paths:
		cutoff.append(p.points.size() - 1)
	
	var pairs = []
	for i in range(n):
		for j in range(i + 1, n):
			if all_paths[i].emitter_id == all_paths[j].emitter_id:
				continue
			var best = null
			for idx_i in range(all_paths[i].points.size()):
				var pt = all_paths[i].points[idx_i]
				var idx_j = all_paths[j].points.find(pt)
				if idx_j != -1:
					var tile = grid[pt.x][pt.y]
					if tile != null and tile.type == 1: #mirror tile type
						var dir_i = all_paths[i].dirs[idx_i]
						var dir_j = all_paths[j].dirs[idx_j]
						if dir_i == -dir_j:
							continue
						var rot_1 = dir_i == Vector2i(1, 0) or dir_j == Vector2i(1, 0)
						var rot_2 = dir_i == Vector2i(0, 1) or dir_j == Vector2i(0, 1)
						var rot_3 = dir_i == Vector2i(-1, 0) or dir_j == Vector2i(-1, 0)
						var rot_4 = dir_i == Vector2i(0, -1) or dir_j == Vector2i(0, -1)
						if (tile.rotation_state%2 == 1) and ((rot_1 and rot_2) or (rot_3 and rot_4)):
							continue
						elif (tile.rotation_state%2 == 0) and ((rot_3 and rot_2) or (rot_1 and rot_4)):
							continue
					if (tile != null) and (tile.type == 3 or tile.type == 0 or tile.type == -1 or tile.type == -3): #emitter, target, ow obstacle and bridge
						continue
					
					if best == null or abs(idx_i - idx_j) < abs(best.idx_i - best.idx_j):
						best = {"idx_i": idx_i, "idx_j": idx_j}
			if best != null:
				pairs.append({"i": i, "j": j, "idx_i": best.idx_i, "idx_j": best.idx_j})
	
	for iteration in range(n + 2):
		var new_cutoff = []
		for p in all_paths:
			new_cutoff.append(p.points.size() - 1)
		for pair in pairs:
			if pair.idx_i <= cutoff[pair.i] and pair.idx_j <= cutoff[pair.j]:
				new_cutoff[pair.i] = min(new_cutoff[pair.i], pair.idx_i)
				new_cutoff[pair.j] = min(new_cutoff[pair.j], pair.idx_j)
		cutoff = new_cutoff
	
	var collisions = []
	for pair in pairs:
		if pair.idx_i == cutoff[pair.i] and pair.idx_j == cutoff[pair.j]:
			var pt = all_paths[pair.i].points[pair.idx_i]
			if pt not in collisions:
				collisions.append(pt)
	
	for i in range(n):
		all_paths[i].points = all_paths[i].points.slice(0, cutoff[i] + 1)
	
	return collisions
	
func _find_collision(points_a: Array, points_b: Array) -> Variant:
	for p in points_a:
		if p in points_b: return p
	return null

func _truncate_path(path_data: Dictionary, cutoff: Vector2i) -> void:
	var idx = path_data.points.find(cutoff)
	if idx != -1:
		path_data.points = path_data.points.slice(0, idx + 1)
	
	var new_length = idx + 1
	if new_length < path_data.points.size():
		path_data.points = path_data.points.slice(0, idx + 1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
