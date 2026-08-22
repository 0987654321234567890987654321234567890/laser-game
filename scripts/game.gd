class_name Game
extends Node2D

enum Piece {MIRROR = 1, SPLITTER = 2, BRIDGE = 3}

#scenes (objects for each piece)
@export var piece_scene: PackedScene
@export var stable_scene: PackedScene

@export var laser_texture: Texture2D
@export var piece_textures: Dictionary[Piece, Texture2D]
@export var target_texture: Texture2D
@export var target_white_texture: Texture2D
@export var blocker_texture: Texture2D
@export var one_way_obstacle_texture: Texture2D
@export var obstacle_texture: Texture2D

#count of every piece type
@export var _piece_counts: Dictionary

#unselected and selected textures for UI slots
@export var style_default: StyleBoxFlat
@export var style_selected: StyleBoxFlat

@export var laser_colors: Array[Color] = [
	Color.RED,
	Color.GREEN,
	Color.BLUE,
	Color.ORANGE,
	Color.AQUA,
	Color.DARK_ORCHID
]

var used_colors: Array[int] = []

var grid: Array[Array]

var piece_preview: Area2D
var preview_rotation_state: int
var preview_rotation: float = 0.0

#selected piece
var sel_piece = Piece.MIRROR

#emitters
var emitters: Array

var next_emitter_id: int = 0
var next_target_id: int = 0

var curr_level_idx: int = 0
var curr_level: Level = null

@onready var tilemap = $TileMapLayer
#UI (hbc = HBoxContainer, or each row of UI)
#child 0 = TextureRect
#child 1 = Label
@onready var piece_hbcs: Dictionary = {
	Piece.MIRROR: $UI/SidePanel/VBoxContainer/MirrorLabel,
	Piece.SPLITTER: $UI/SidePanel/VBoxContainer/SplitterLabel,
	Piece.BRIDGE: $UI/SidePanel/VBoxContainer/BridgeLabel,
}

@onready var laser_system = $LaserSystem

#tilemaplayer
@onready var tml = $TileMapLayer

@onready var laser_lines = $TileMapLayer/LaserLines

@onready var level_trans_timer: Timer = $Levels/LevelTransitionTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_piece_prev_setup()
	
	_load_level(0)
	
	
	
	
func _input(event: InputEvent):
	
	if not level_trans_timer.is_stopped(): return
	
	if _non_board_interactions(event): return
	
	if _on_board_interactions(event): clear_lasers()
			
			
func _process(delta: float) -> void:
	if tilemap.mouse_grid == Vector2i(-1000, -1000):
		piece_preview.visible = false
		return
	if grid[tilemap.mouse_grid.x][tilemap.mouse_grid.y] == null:
		if _piece_counts[sel_piece] == 0: return
		piece_preview.visible = true
		piece_preview.global_position = tilemap.mouse_gp
		piece_preview.get_child(1).texture = piece_textures[sel_piece]
		piece_preview.rotate_from_state(preview_rotation_state)
		piece_preview.scale = Vector2(1.0, 1.0)
	else:
		piece_preview.visible = false

func _grid_setup() -> void:
	clear_lasers()
	for x in range(grid.size()):
		for y in range(grid[0].size()):
			if grid[x][y] != null: grid[x][y].queue_free()
	grid.clear()
	
	emitters.clear()
	
	for i in range(12):
		var row = []
		for j in range(8):
			row.append(null)
		grid.append(row)

func _load_level(level: int):
	
	
	_grid_setup()
	
	curr_level_idx = level
	curr_level = Levels.list[curr_level_idx]
	
	_piece_counts = curr_level.get_piece_counts()
	
	for i in range(curr_level.laser_locations.size()):
		_place_laser(curr_level.laser_locations[i], curr_level.laser_rotations[i], curr_level.laser_colors[i])
		
	for i in range(curr_level.target_locations.size()):
		_place_target(curr_level.target_locations[i], curr_level.target_colors[i])
		
	for b in curr_level.blocker_locations:
		_place_blocker(b)
		
	for i in range(curr_level.one_way_obstacles_locations.size()):
		_place_one_way_obstacle(curr_level.one_way_obstacles_locations[i], curr_level.one_way_obstacles_rotations[i])
		
	for b in curr_level.obstacles_locations:
		_place_obstacle(b)
		
	_update_labels()
		
	

func _piece_prev_setup() -> void:
	piece_preview = piece_scene.instantiate()
	add_child(piece_preview)
	piece_preview.get_child(1).self_modulate = Color(1, 1, 1, 0.5)
	piece_preview.visible = false

func _place_laser(pos: Vector2i, dir: int, color: int):
	var l = piece_scene.instantiate()
	l.position = tilemap.grid_to_global(pos)
	l.type = 0
	l.pos = pos
	l.rotate_from_state(dir)
	l.get_child(1).texture = laser_texture
	
	grid[pos.x][pos.y] = l
	
	l.emitter_id = color
	
	var color_idx = color
	l.color_index = color_idx
	used_colors.append(color_idx)
	
	l.modulate = laser_colors[color_idx]
	
	tml.add_child(l)
	
	emitters.append(l)

func _place_target(pos: Vector2i, color: int):
	var t = stable_scene.instantiate()
	t.position = tilemap.grid_to_global(pos)
	t.type = -1
	t.get_child(1).texture = target_texture
	
	t.target_id = color
	
	t.get_child(1).modulate = laser_colors[color]
	t.get_child(2).visible = true
	t.get_child(2).texture = target_white_texture
	
	tml.add_child(t)
	
	grid[pos.x][pos.y] = t
	
func _place_blocker(pos: Vector2i):
	var b = stable_scene.instantiate()
	b.position = tilemap.grid_to_global(pos)
	b.type = -2
	b.get_child(1).texture = blocker_texture
	b.z_index = 0
	
	tml.add_child(b)
	
	grid[pos.x][pos.y] = b

func _place_one_way_obstacle(pos: Vector2i, dir: int):
	var t = stable_scene.instantiate()
	t.position = tilemap.grid_to_global(pos)
	t.type = -3
	t.get_child(1).texture = one_way_obstacle_texture
	t.rotate_from_state(dir)
	tml.add_child(t)
	
	grid[pos.x][pos.y] = t
	
func _place_obstacle(pos: Vector2i):
	var b = stable_scene.instantiate()
	b.position = tilemap.grid_to_global(pos)
	b.type = -4
	b.get_child(1).texture = obstacle_texture
	
	tml.add_child(b)
	
	grid[pos.x][pos.y] = b

func _non_board_interactions(event: InputEvent) -> bool:
	var switch_item = event is InputEventKey and event.pressed and event.keycode >= KEY_0 and event.keycode <= KEY_9
	var start_sim = event.is_action_pressed("temp_start")
	
	if switch_item:
		var i = event.keycode - KEY_0
		var index = i-1
		if index >= 0 and index < _piece_counts.size() and _piece_counts.values()[index] != 0:
			sel_piece = _piece_counts.keys()[index]
	if start_sim:
		var x = laser_system.trace_all_lasers(emitters, grid, grid.size(), grid[0].size())
		var collision_points: Array = laser_system.check_collisions(x, grid)
		
		if _check_win_condition(x):
			level_trans_timer.start()
		else: print("loss")
		
		draw_lasers(x)
	
	return switch_item or start_sim

func _on_board_interactions(event: InputEvent) -> bool:
	
	if tilemap.mouse_grid == Vector2i(-1000, -1000): return false
	
	var place_piece = event.is_action_pressed("place_piece")
	var delete_piece = event.is_action_pressed("delete_piece")
	var rotate_piece = event.is_action_pressed("rotate_piece")
	
	var sel_gp: Area2D = grid[tilemap.mouse_grid.x][tilemap.mouse_grid.y]
	var t: Texture2D
	var sel_gptype: Piece
	if sel_gp != null:
		sel_gptype = sel_gp.type
	else: sel_gptype = -2
	
	
	if place_piece:
		if _piece_counts[sel_piece] > 0 and sel_gp == null:
			var o: Area2D = piece_scene.instantiate()
			tml.add_child(o)
			o.get_child(1).texture = piece_textures[sel_piece]
			o.position = tilemap.mouse_gp
			o.rotate_from_state(preview_rotation_state)
			
			o.type = sel_piece
			o.pos = tilemap.mouse_grid
			
			_piece_counts[sel_piece] -= 1
			
			grid[tilemap.mouse_grid.x][tilemap.mouse_grid.y] = o
				
	elif delete_piece:
		if sel_gptype in Piece.values():
			_piece_counts[sel_gptype] += 1
			var piece = grid[tilemap.mouse_grid.x][tilemap.mouse_grid.y]
			if piece.type == 0:  # laser
				used_colors.erase(piece.color_index)
				emitters.erase(piece)
	
			piece.queue_free()
			grid[tilemap.mouse_grid.x][tilemap.mouse_grid.y] = null
	elif rotate_piece:
		if sel_gptype in Piece.values() or sel_gptype == 0:
			var p = grid[tilemap.mouse_grid.x][tilemap.mouse_grid.y]
			p.rotate_from_state((p.rotation_state + 1)%4)
		preview_rotation_state = (preview_rotation_state + 1)%4
		preview_rotation = preview_rotation_state * 90.0
	
		
	_update_labels()
	
	return place_piece or delete_piece or rotate_piece
	
func _get_available_color_index() -> int:
	for i in range(laser_colors.size()):
		if i not in used_colors:
			return i
	return emitters.size() % laser_colors.size()
		

func _update_labels() -> void:
	for p in Piece.values():
		
		if _piece_counts[p] == 0:
			piece_hbcs[p].get_child(0).visible = false
			continue
		else:
			piece_hbcs[p].get_child(0).visible = true
		
		_get_label(piece_hbcs[p]).text = str(_piece_counts[p])
		_get_sprite(piece_hbcs[p]).texture = piece_textures[p]
		if p == sel_piece:
			piece_hbcs[p].get_child(0).add_theme_stylebox_override("panel", style_selected)
		else:
			piece_hbcs[p].get_child(0).add_theme_stylebox_override("panel", style_default)
		
func _get_label(hbc: Node) -> Label:
	return hbc.get_child(0).get_child(1)
func _get_sprite(hbc: Node) -> TextureRect:
	return hbc.get_child(0).get_child(0)
	
	
func _check_win_condition(all_paths: Array) -> bool:
	var targets_hit = {}
	
	for path_data in all_paths:
		for pt in path_data.points:
			var tile = grid[pt.x][pt.y]
			if (tile != null) and (tile.type == -1) and (tile.target_id == path_data.color_index):
				targets_hit[pt] = true
				
	for x in range(grid.size()):
		for y in range(grid[0].size()):
			var tile = grid[x][y]
			if tile != null and tile.type == -1:
				if not targets_hit.has(Vector2i(x, y)): return false
				
	return true

func draw_lasers(all_paths: Array) -> void:
	clear_lasers()
		
	for path_data in all_paths:
		var line = Line2D.new()
		line.width = 4
		line.default_color = laser_colors[path_data.color_index]
		for grid_pos in path_data.points:
			line.add_point(tilemap.grid_to_global(grid_pos))
		laser_lines.add_child(line)

func clear_lasers() -> void:
	next_emitter_id = 0
	next_target_id = 0
	used_colors.clear()
	for child in laser_lines.get_children():
		child.queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_timer_timeout() -> void:
	_load_level(curr_level_idx + 1)
	level_trans_timer.stop()
