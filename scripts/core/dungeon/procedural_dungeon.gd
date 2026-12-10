@tool
extends Node
class_name ProceduralDungeon

const MIN_HORIZONTAL_ROOM_SIZE: int = 5
const MAX_HORIZONTAL_ROOM_SIZE: int = 10
const MIN_VERTICAL_ROOM_SIZE: int = 2
const MAX_VERTICAL_ROOM_SIZE: int = 10

const ROOMS_QUANTITY: int = 5

func _ready() -> void:
	generate_dungeon(ROOMS_QUANTITY)

func generate_dungeon(room_quantity: int):

	var actual_position
