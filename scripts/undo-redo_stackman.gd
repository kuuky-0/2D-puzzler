extends Node
@export var player: CharacterBody2D
var undo_stack: Array[Dictionary] = []
var redo_stack: Array[Dictionary] = []
var move_history_recording := false # used so that 'undo'/'redo' doesn't count as a
						  			# separate action to be recorded into the stacks

func _ready() -> void:
	player.move_committed.connect(_on_move_committed)
	
func _process(_delta: float) -> void:
	if(Input.is_action_just_pressed("undo")): undo()
	elif(Input.is_action_just_pressed("redo")): redo()

func _on_move_committed(dir: Vector2i) -> void:
	if move_history_recording: return
	undo_stack.append({
		"type": "player_move",
		"dir": dir
	})
	redo_stack.clear()

func undo() -> void:
	if undo_stack.is_empty(): return
	var action = undo_stack.pop_back()
	move_history_recording = true
	
	match action["type"]:
		"player_move":
			player.apply_move(-action["dir"])
	move_history_recording = false
	redo_stack.append(action)

func redo() -> void:
	if redo_stack.is_empty(): return
	var action = redo_stack.pop_back()
	move_history_recording = true;
	
	match action["type"]:
		"player_move":
			player.apply_move(+action["dir"])
	move_history_recording = false
	undo_stack.append(action)
