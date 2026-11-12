extends CharacterBody2D


const SPEED = 300.0


func _physics_process(delta: float) -> void:
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var directionX := Input.get_axis("ui_left", "ui_right")
	var directionY := Input.get_axis("ui_up", "ui_down")
	
	# combine directions
	var direction := Vector2(directionX, directionY).normalized()

	# move
	velocity = direction * SPEED
	
	move_and_slide()
