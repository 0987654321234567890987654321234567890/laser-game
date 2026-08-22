extends Node

var level1: Level = Level.new(
	0, #id
	{ #piece counts
		Game.Piece.MIRROR: 1,
		Game.Piece.SPLITTER: 0,
		Game.Piece.BRIDGE: 0,
	},
	[ #laser locations
		Vector2i(8, 1)
	],
	[ #laser rotations
		1
	],
	[0], #laser colors
	[ #target locations
		Vector2i(1, 6)
	],
	[ #target colors
		0
	]
	
)

var level2: Level = Level.new(
	1, #id
	{
		Game.Piece.MIRROR: 2,
		Game.Piece.SPLITTER: 0,
		Game.Piece.BRIDGE: 0,
	}, #piece counts
	[
		Vector2i(9, 4),
		Vector2i(5, 6),
	], #laser locations
	[1, 0], #laser rotations
	[0, 1], #laser colors
	[
		Vector2i(2, 4),
		Vector2i(5, 2),
	], #target locations
	[0, 1], #target colors
	[
		#Vector2i(0, 0),Vector2i(0, 1),Vector2i(0, 2),Vector2i(0, 3),
		#Vector2i(0, 4),Vector2i(0, 5),Vector2i(0, 6),Vector2i(0, 7),
		#Vector2i(11, 0),Vector2i(11, 1),Vector2i(11, 2),Vector2i(11, 3),
		#Vector2i(11, 4),Vector2i(11, 5),Vector2i(11, 6),Vector2i(11, 7),
		#
		#Vector2i(1, 0),Vector2i(2, 0),Vector2i(3, 0),Vector2i(4, 0),Vector2i(5, 0),
		#Vector2i(6, 0),Vector2i(7, 0),Vector2i(8, 0),Vector2i(9, 0),Vector2i(10, 0),
		#Vector2i(1, 7),Vector2i(2, 7),Vector2i(3, 7),Vector2i(4, 7),Vector2i(rrrrrrr5, 7),
		#Vector2i(6, 7),Vector2i(7, 7),Vector2i(8, 7),Vector2i(9, 7),Vector2i(10, 7),
	], #blocker locations
	[], #ow_obstacles locations
	[], #ow_obstacles rotations
	[] #obstacle locations
	
	
)

var level3: Level = Level.new(
	1, #id
	{
		Game.Piece.MIRROR: 2,
		Game.Piece.SPLITTER: 0,
		Game.Piece.BRIDGE: 0,
	}, #piece counts
	[
		Vector2i(6, 6),
		Vector2i(1, 4),
	], #laser locations
	[0, 3], #laser rotations
	[0, 1], #laser colors
	[
		Vector2i(9, 3),
		Vector2i(6, 1),
	], #target locations
	[0, 1], #target colors
	[Vector2i(1, 1), Vector2i(6, 4)], #blocker locations
	[], #ow_obstacles locations
	[], #ow_obstacles rotations
	[] #obstacle locations
	
	
)

var level4: Level = Level.new(
	1, #id
	{
		Game.Piece.MIRROR: 4,
		Game.Piece.SPLITTER: 0,
		Game.Piece.BRIDGE: 0,
	}, #piece counts
	[
		Vector2i(3, 6),
		Vector2i(9, 2),
		Vector2i(9, 6),
	], #laser locations
	[0, 1, 1], #laser rotations
	[0, 1, 2], #laser colors
	[
		Vector2i(3, 2),
		Vector2i(3, 0),
		Vector2i(5, 7),
	], #target locations
	[0, 1, 2], #target colors
	[Vector2i(9, 7)], #blocker locations
	[], #ow_obstacles locations
	[], #ow_obstacles rotations
	[
		Vector2i(1, 4), Vector2i(2, 4), Vector2i(3, 4), Vector2i(4, 4), Vector2i(5, 4)
	] #obstacle locations
	
	
)


var level5: Level = Level.new(
	1, #id
	{
		Game.Piece.MIRROR: 7,
		Game.Piece.SPLITTER: 0,
		Game.Piece.BRIDGE: 0,
	}, #piece counts
	[
		Vector2i(9, 6),
		Vector2i(4, 5),
		Vector2i(0, 2),
	], #laser locations
	[0, 0, 2], #laser rotations
	[0, 1, 2], #laser colors
	[
		Vector2i(11, 4),
		Vector2i(4, 0),
		Vector2i(2, 0)
	], #target locations
	[0, 1, 2], #target colors
	[
		Vector2i(0, 5), Vector2i(0, 6), Vector2i(0, 7),
		Vector2i(1, 5), Vector2i(1, 6), Vector2i(1, 7),
		Vector2i(2, 5), Vector2i(2, 6), Vector2i(2, 7),
		Vector2i(3, 5), Vector2i(3, 6), Vector2i(3, 7),
		
		Vector2i(9, 0)
	], #blocker locations
	[], #ow_obstacles locations
	[], #ow_obstacles rotations
	[
		Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 0), Vector2i(1, 2), Vector2i(2, 1), Vector2i(2, 2),
		Vector2i(3, 3)
		#Vector2i(4, 2), Vector2i(5, 2), Vector2i(6, 2), Vector2i(7, 2),
		#Vector2i(4, 3), Vector2i(5, 3), Vector2i(6, 3), Vector2i(7, 3),
	] #obstacle locations
	
	
)

var level6: Level = Level.new(
	1, #id
	{
		Game.Piece.MIRROR: 1,
		Game.Piece.SPLITTER: 1,
		Game.Piece.BRIDGE: 0,
	}, #piece counts
	[
		Vector2i(10, 2),
	], #laser locations
	[1,], #laser rotations
	[0,], #laser colors
	[
		Vector2i(9, 6),
		Vector2i(3, 3)
	], #target locations
	[0, 0,], #target colors
	[], #blocker locations
	[], #ow_obstacles locations
	[], #ow_obstacles rotations
	[] #obstacle locations
	
	
)

var list: Array[Level] = [
	level6,
	level1,
	level2,
	level3,
	level4,
	level5,
	
	level6,
	
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
