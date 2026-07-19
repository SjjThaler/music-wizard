extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print('Viewport: ')
	var v = get_viewport()
	print(v)
	var t = get_tree()
	print('Root: ')
	print(t.root)
	print(v == t.root)
	
	
	print(v.world_2d)
	print(v.world_2d.canvas)
	
	var item_id = get_canvas_item()
	var rect = Rect2(100, 100, 100, 300)
	var color = Color(0.3, 0.8, 0.5)
	
	RenderingServer.canvas_item_add_rect(item_id, rect, color)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += 1
