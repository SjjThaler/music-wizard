extends CharacterBody2D


const SPEED = 300.0

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var direction := Vector2(
		Input.get_axis("ui_left", "ui_right"), 
		Input.get_axis("ui_up", "ui_down")
		)
	
	if direction:
		velocity = direction.normalized() * SPEED
		
	else:
		velocity = Vector2(0,0)
		
	
	move_and_slide()
