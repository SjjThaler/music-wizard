extends Area2D

@export_file("*.tscn") var target_scene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.connect("body_entered", _on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file(target_scene)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(Nodelta: float) -> void:
	pass
