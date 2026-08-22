extends Area2D

#type ids

#0 - laser/emitter
#1 - mirror
#2 - splitter



var type: int
var pos: Vector2i

var emitter_id: int = -1
var color_index: int

var rotation_state: int

func _on_mouse_entered() -> void:
	scale = Vector2(1.1, 1.1)


func _on_mouse_exited() -> void:
	scale = Vector2(1.0, 1.0) # Replace with function body.


func rotation_v2i() -> Vector2i:
	var rd = int(rotation_degrees)%360
	print(rd)
	var dir
	if rd >= 0 and rd < 90: dir = Vector2i(0, -1)
	elif rd >= 90 and rd < 180: dir = Vector2i(-1, 0)
	elif rd >= 180 and rd < 270: dir = Vector2i(0, 1)
	elif rd >= 270 and rd < 360: dir = Vector2i(1, 0)
	return dir

func rotate_from_state(state: int) -> void:
	rotation_state = state
	rotation_degrees = state*90.0
