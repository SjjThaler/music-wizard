extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ci = get_canvas_item()
	var rect = Rect2(10, 200, 50, 50)
	var color = Color(0.5, 0.3, 0.7)
	
	RenderingServer.canvas_item_add_rect(ci, rect, color)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
