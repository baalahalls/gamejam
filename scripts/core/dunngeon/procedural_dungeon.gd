extends Node
class_name ProceduralDungeon

enum BLOCKS_TYPE {
	NOTHING,
	FLOOR
}

const MAX_ROOMS_SIZE: int = 5
const MIN_ROOMS_SIZE: int = 3

const DUNGEONS_ROOMS_QUANTITY: int = 10;

const GRID_SIZE: int = 2;

var rooms: Dictionary = {}

func _ready() -> void:
	generate_dungeon(DUNGEONS_ROOMS_QUANTITY)
	build_dungeon_visual()

func generate_dungeon(rooms_quantity: int) -> void:

	var actual_position: Vector2 = Vector2.ZERO

	var directions = [
		Vector2(-1, 0), # left
		Vector2(1, 0), # right
		Vector2(0, -1), # up
		Vector2(0, 1) # down
	]

	for room in range(rooms_quantity):

		var direction = directions[randi_range(0, 3)]

		var room_size: int = randi_range(MIN_ROOMS_SIZE, MAX_ROOMS_SIZE)
		var room_blocks: Dictionary = generate_room_blocks(room_size)

		rooms[actual_position] = { "size": }


func get_block_type(block_coords : Vector2i) -> BLOCKS_TYPE:

	if blocks.has(block_coords):

		return blocks[block_coords]["type"]
	else:

		return BLOCKS_TYPE.NOTHING

func generate_room_blocks(size: int) -> Dictionary:

	for y in range(-size, size):

		for x in range(-size, size):

			var pool: float = randf()

			if pool < 0.8:

func build_dungeon_visual() -> void:

	for block_coords in blocks.keys():

		var block = blocks[block_coords]

		match block.type:

			BLOCKS_TYPE.FLOOR:

				var mesh_instance: MeshInstance3D = MeshInstance3D.new()
				var plane_mesh: PlaneMesh = PlaneMesh.new()

				plane_mesh.size = Vector2(GRID_SIZE, GRID_SIZE)

				mesh_instance.mesh = plane_mesh

				mesh_instance.position = Vector3(block_coords.x, 0 ,block_coords.y)
				self.add_child(mesh_instance)

			BLOCKS_TYPE.NOTHING:

				continue
