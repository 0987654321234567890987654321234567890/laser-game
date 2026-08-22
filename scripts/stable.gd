extends Area2D

#-1 - target
#-2 - blocker
#-3 - one way obstacle
#-4 - obstacle
var type: int
var target_id: int = -1

func rotation_state() -> int:
	var rd = int(rotation_degrees) % 360
	return rd / 90

func rotation_v2i() -> Vector2i:
	var rd = int(rotation_degrees)%360
	var dir
	if rd == 0: dir = Vector2i(0, -1)
	elif rd == 90: dir = Vector2i(-1, 0)
	elif rd == 180: dir = Vector2i(0, 1)
	elif rd == 270: dir = Vector2i(1, 0)
	return dir

func rotate_from_state(state: int) -> void:
	rotation_degrees = state*90
