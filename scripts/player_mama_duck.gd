class_name PlayerMamaDuck
extends Node2D

#@onready var blink: AnimatedSprite2D = $AnimatedSprite2D
@onready var blink: AnimatedSprite2D = get_node_or_null("AnimatedSprite2D")

signal move_requested(direction: Vector2i) # used to call the flood fill code
signal move_committed(direction: Vector2i) # undo/redo stack

const tile_size: Vector2 = Vector2(32, 32)
var sprite_node_pos_tween: Tween
var cell := Vector2i.ZERO # used in flood fill code to track player node position

func _ready() -> void:
	if blink != null:
		blink_timer()
		
	cell = Vector2i((global_position / tile_size).floor())
	
	cell = Vector2i((global_position / tile_size).floor())	# gets player position in grid
	cell = Vector2i((global_position / tile_size).floor())
	move_requested.connect(_on_move_requested) # debug move remove if unneeded

# debug move remove if unneeded
func _on_move_requested(dir: Vector2i) -> void:
	print("sig received", dir)
	apply_move(dir)
	
# I removed the ray casts because they will fail when they detect another duck
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_up"):
		# _move(Vector2(0,-1))
		request_move(Vector2i.UP)
	elif Input.is_action_just_pressed("ui_down"):
		# _move(Vector2(0,1))
		request_move(Vector2i.DOWN)
	elif Input.is_action_just_pressed("ui_left"):
		# _move(Vector2(-1,0))
		request_move(Vector2i.LEFT)
	elif Input.is_action_just_pressed("ui_right"):
		# _move(Vector2(1,0))
		request_move(Vector2i.RIGHT)

# plays blink animation
func blink_timer():
	while is_inside_tree(): # builtin godot function
		await get_tree().create_timer(randf_range(5.0, 10.0)).timeout

		if not is_inside_tree():
			return

		blink.play("blink")
		await blink.animation_finished
		
	
# calls the flood fill with the direction specified in _physics_process	
func request_move(dir: Vector2i) -> void:
	#print("move request") #debug
	move_requested.emit(dir)
	
# changed to be called from flood fill since that needs to validate the move
func apply_move(dir: Vector2i) -> void:
	cell += dir
	global_position += Vector2(dir) * tile_size
	move_committed.emit(dir)
	
	if blink == null:
		return
	blink.global_position = global_position - Vector2(dir) * tile_size

	
	#print(global_position) #debug
	#$AnimatedSprite2D.global_position = global_position - Vector2(dir) * tile_size
	
	# animations
	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_node_pos_tween.tween_property(
		$AnimatedSprite2D, "position", Vector2.ZERO, 0.185
	).set_trans(Tween.TRANS_SINE)
	
	move_committed.emit(dir)
