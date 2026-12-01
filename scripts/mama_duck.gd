extends CharacterBody2D
@onready var tiles = $"../TileMap"

#signal movement_requested(direction: Vector2)
#
#func _physics_process(delta: float) -> void:
	## input map (wasd and arrow keys)
	#if Input.is_action_just_pressed("up"):
		#requestMovement(Vector2.UP)
	#elif Input.is_action_just_pressed("down"):
		#requestMovement(Vector2.DOWN)
	#elif Input.is_action_just_pressed("left"):
		#requestMovement(Vector2.LEFT)	
	#elif Input.is_action_just_pressed("right"):
		#requestMovement(Vector2.RIGHT)
	#
#func requestMovement(direction: Vector2) -> void:		# checks with flood fill
	#movement_requested.emit(direction)
#
#func applyMovement(targetTile: Vector2i) -> void:
	#var targetPosition = tiles.to_global(tiles.map_to_local(targetTile))
#
	#global_position = targetPosition
#
##func tileMovement(direction:Vector2):
	##var currentTile = tiles.local_to_map(tiles.to_local(global_position))
	##var targetTile = currentTile+Vector2i(direction)
## if tile exists then able to move
	##if tiles.get_cell_source_id(0, targetTile) !=-1:
		##var targetPosition = tiles.to_global(tiles.map_to_local(targetTile))
		##global_position = targetPosition
 #


#tile movement without flood fill
func _physics_process(delta: float) -> void:
	# input map (wasd and arrow keys)
	if Input.is_action_just_pressed("up"):
		tileMovement(Vector2.UP)
	elif Input.is_action_just_pressed("down"):
		tileMovement(Vector2.DOWN)
	elif Input.is_action_just_pressed("left"):
		tileMovement(Vector2.LEFT)	
	elif Input.is_action_just_pressed("right"):
		tileMovement(Vector2.RIGHT)

func tileMovement(direction:Vector2):
	var currentTile = tiles.local_to_map(tiles.to_local(global_position))
	var targetTile = currentTile+Vector2i(direction)
 #if tile exists then able to move
	if tiles.get_cell_source_id(0, targetTile) !=-1:
		var targetPosition = tiles.to_global(tiles.map_to_local(targetTile))
		global_position = targetPosition
