extends Node
@export var player: PlayerMamaDuck
@export var move_man: Node # movementvalidation.gd
var undo_stack: Array[Dictionary] = []
var redo_stack: Array[Dictionary] = []
var move_history_recording := false # used so that 'undo'/'redo' doesn't count as a
						  			# separate action to be recorded into the stacks

func _ready() -> void:
	move_man.move_committed.connect(_on_move_committed)

func _on_move_committed(dir: Vector2i, movers: Array[Vector2i]) -> void:
	if move_history_recording: return
	undo_stack.append({
		"type": "player_move",
		"dir": dir,
		"movers": movers.duplicate() # duplicates entries from movers from movement_validation
									 # done prior to being used in undo()/redo() funcs, so cur pos is recorded for easy redo()
	})
	redo_stack.clear()

func undo() -> void:
	if undo_stack.is_empty(): return
	var action = undo_stack.pop_back()
	move_history_recording = true
	
	match action["type"]:
		"player_move":
			var dir: Vector2i = -action["dir"]
			player.apply_move(dir)
			
			# resets og pos of ducklings
			var movers: Array[Vector2i] = action["movers"]
			var cur_movers: Array[Vector2i] = []
			for cell in movers: cur_movers.append(cell - dir)
			
			move_man.shift_objects(cur_movers, dir)
	move_history_recording = false
	redo_stack.append(action)
	
func redo() -> void:
	if redo_stack.is_empty(): return
	var action = redo_stack.pop_back()
	move_history_recording = true
	
	match action["type"]:
		"player_move":
			var dir: Vector2i = +action["dir"]
			player.apply_move(dir)
			
			var movers: Array[Vector2i] = action["movers"]
			move_man.shift_objects(movers, dir)
	move_history_recording = false
	undo_stack.append(action)

func _process(_delta: float) -> void:
	if(Input.is_action_just_pressed("undo")): undo()
	if(Input.is_action_just_pressed("redo")): redo()
