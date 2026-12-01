extends Node
#signal move_requested(direction: Vector2i)
const DIRECTIONS: Array[Vector2i] = [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]
@export var player: PlayerMamaDuck
@export var duckling: Duckling
@export var duckling2: Duckling
@export var duckling3: Duckling
@export var duckling4: Duckling

var maps: Array[Node] = []
var selected_map: TileMap
const tile_size: Vector2 = Vector2(32, 32)
var objects := {} # list of objects loaded from the tilemap that include rocks or other obstacles
signal move_committed(dir: Vector2i, movers: Array[Vector2i]) # undo/redo stack
signal game_won #needs to touch water.
var water_cells := {} # water from the tilemap. Using paint in the TileSet editor and custom data layers
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	player.move_requested.connect(_on_move_requested) # when player movement emits signal call the _on_move_requested function (move_requested.emit(dir) #dir = direction player wants to move

	# pick a random map
	randomize()
	var maps_node = get_node("../Maps")
	maps = maps_node.get_children()
	selected_map = maps.pick_random() as TileMap
	for current_map in maps:
		current_map.visible = (current_map == selected_map)
		
	# scan only  selected TileMap
	# FIX: check which layers exist on the TileSet before asking for them
	# (get_collision_polygons_count(0) errors when the TileSet has no physics layer)
	var tile_set := selected_map.tile_set
	var has_physics := tile_set.get_physics_layers_count() > 0
	var has_solid_layer := tile_set.has_custom_data_layer_by_name("solid")
	var has_water_layer := tile_set.has_custom_data_layer_by_name("water/win")

	for layer in range(selected_map.get_layers_count()):
		for tile_coords in selected_map.get_used_cells(layer):
			var tile_data = selected_map.get_cell_tile_data(layer, tile_coords)
			if tile_data == null:
				continue
			var world_pos: Vector2 = selected_map.to_global(selected_map.map_to_local(tile_coords))
			var grid_cell: Vector2i = Vector2i((world_pos / tile_size).floor())

			var is_solid: bool = false
			if has_solid_layer: #check for obstacles
				is_solid = bool(tile_data.get_custom_data("solid"))
			if has_physics and tile_data.get_collision_polygons_count(0) > 0:
				is_solid = true
			if is_solid:
				objects[grid_cell] = {"attachable": false, "node": null}
			if has_water_layer and bool(tile_data.get_custom_data("water/win")): #check for water
				water_cells[grid_cell] = true

	# FIX: register ducklings at their real positions instead of hard-coded cells.
	# Uses global_position (not duckling.cell) because the ducklings' own _ready
	# runs after this one, so their .cell isn't set yet.
	for d in [duckling, duckling2, duckling3, duckling4]:
		objects[_node_cell(d)] = { "attachable": true, "node": d }
	# TODO populate objects, (getting ducklings and obstacles from level)

func _node_cell(n: Node2D) -> Vector2i:
	return Vector2i((n.global_position / tile_size).floor())


func _on_move_requested(dir: Vector2i) -> void:
	#print(player.cell)
	var group := floodFill() # run flood fill with the condition of if neighbords are ducks (cell: true if in group)
	# sort group (cells closest to the edge of dir come first)
	# print(group)
	var can_move := can_move_check(group, dir) # run dp on group to validate movement (cell: true if can move)
	# check if the player can move
	#print(can_move)
	if not can_move[player.cell]:
		return
	var movers := move_flood_fill(can_move) # run a second flood fill with the condition of if neighbors can move
	#print(movers)
	player.apply_move(dir)
	shift_objects(movers, dir)
	move_committed.emit(dir, movers)
	
	if check_win():
		print("You win!")
		game_won.emit()
		get_tree().change_scene_to_file("res://scenes/win_screen.tscn")
		
	return
	# call the movement logic on the ducks and player move(movers: Dictionary) -> void
	
# finds all connectable groups surrounding a player
func floodFill() -> Dictionary:
	var group := {player.cell: true} # (cell: true if in group)
	var queue: Array[Vector2i] = [player.cell]
	
	while not queue.is_empty():
		var curr: Vector2i = queue.pop_front()
		for dir in DIRECTIONS:
			var neighbor := curr + dir
			if group.has(neighbor):
				continue
			if not objects.get(neighbor, false): 
				continue
			if not objects.has(neighbor) or not objects[neighbor].attachable:
				continue
			group[neighbor] = true
			queue.append(neighbor)
	return group
	
func can_move_check(group: Dictionary, dir: Vector2i) -> Dictionary:
	# sorts by closest to the direction moved in first
	var order: Array = group.keys()
	order.sort_custom(func(a: Vector2i, b: Vector2i) -> bool:
		return (a.x * dir.x + a.y * dir.y) > (b.x * dir.x + b.y * dir.y))
	var can_mover := {}
	for cell: Vector2i in order:
		var destination := cell + dir
		# TODO grid bound validation 
		if group.has(destination): # destination should be checked first based on sorting function
			can_mover[cell] = can_mover[destination]
		elif objects.has(destination): # should contain any obstacles 
			can_mover[cell] = false
		else:
			can_mover[cell] = true
	return can_mover

# defines all cells that can move after being grouped together by the first floodfill
func move_flood_fill(can_move: Dictionary) -> Array[Vector2i]:
	var movers: Array[Vector2i] = []
	var connected := {player.cell: true} # initalize set
	var queue: Array[Vector2i] = [player.cell]
	while not queue.is_empty():
		var curr: Vector2i = queue.pop_front()
		for dir in DIRECTIONS:
			var neighbor := curr + dir
			if connected.has(neighbor):
				continue
			if not can_move.get(neighbor, false): # checks whether any neighbor in can_move is true
				continue
			connected[neighbor] = true
			movers.append(neighbor)
			queue.append(neighbor)
	return movers

# applies moves for all the ducklings outside player + add the actual objects to move
@warning_ignore("unused_parameter")
func shift_objects(movers: Array[Vector2i], dir: Vector2i) -> void:
		var new_objects := {}
		for cell in movers:
			new_objects[cell + dir] = objects[cell]
			objects.erase(cell)
		for new_cell in new_objects:
			var temp = new_objects[new_cell]
			objects[new_cell] = temp
			#print(temp)
			temp["node"].apply_move(dir)
			
func check_win() -> bool:
	# Must be on a water tile
	if not water_cells.has(player.cell):
		#print(false)
		return false
		
	# Count total normal and awesome non-ugly ducks in the level
	var total_default_ducks: int = 0
	for obj in objects.values():
		if obj["node"] != null and obj["node"] is Duckling and not obj["node"].ugly:
			total_default_ducks += 1
			
	# Check that no ugly ducks are connected to Mother Duck
	var group := floodFill()
	var connected_ugly_ducks: Array[Vector2i] = []
	var connected_default_ducks: int = 0
	
	for cell: Vector2i in group.keys():
		if cell == player.cell:
			continue
		if objects.has(cell) and objects[cell]["node"] != null and objects[cell]["node"].ugly: # check from "Ugly" checkbox
			connected_ugly_ducks.append(cell)
		else:
			connected_default_ducks += 1
	#debug
	var won := connected_ugly_ducks.is_empty() and connected_default_ducks == total_default_ducks
	print(won, " | ugly=", connected_ugly_ducks.size(), " | default=", connected_default_ducks, "/", total_default_ducks)
	return won
