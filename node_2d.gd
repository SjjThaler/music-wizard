extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("hi")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var c = get_child(0)
	print(c.position) # accesses the first pointer in the parent's list of children
	
func _input(event: InputEvent) -> void:
	var s = get_child(1)
	if event is InputEventKey and event.pressed and event.keycode == KEY_SPACE:
		s.play()
		
 
