class_name Level
extends Resource

#level 1 = id 0
var id: int
var piece_counts: Dictionary[Game.Piece, int]
var laser_locations: Array[Vector2i]
var laser_rotations: Array[int]
var laser_colors: Array[int]
var target_locations: Array[Vector2i]
var target_colors: Array[int]
var blocker_locations: Array[Vector2i]
var one_way_obstacles_locations: Array[Vector2i]
var one_way_obstacles_rotations: Array[int]
var obstacles_locations: Array[Vector2i]
var completed: bool = false

func get_piece_counts() -> Dictionary[Game.Piece, int]:
	return piece_counts.duplicate()

func _init(
	p_id: int = 0, p_piece_counts: Dictionary[Game.Piece, int] = {},
	p_laser_locations: Array[Vector2i] = [],
	p_laser_rotations: Array[int] = [],
	p_laser_colors: Array[int] = [],
	p_target_locations: Array[Vector2i] = [],
	p_target_colors: Array[int] = [],
	p_blocker_locations: Array[Vector2i] = [],
	p_one_way_obstacles_locations: Array[Vector2i] = [],
	p_one_way_obstacles_rotations: Array[int] = [],
	p_obstacles_locations: Array[Vector2i] = []
	) -> void:
	
	id = p_id
	piece_counts = p_piece_counts
	laser_locations = p_laser_locations
	laser_rotations = p_laser_rotations
	laser_colors = p_laser_colors
	target_locations = p_target_locations
	target_colors = p_target_colors
	blocker_locations = p_blocker_locations
	one_way_obstacles_locations = p_one_way_obstacles_locations
	one_way_obstacles_rotations = p_one_way_obstacles_rotations
	obstacles_locations = p_obstacles_locations
	
