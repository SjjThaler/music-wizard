extends AudioStreamPlayer

@export var root_offset: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if root_offset < 0:
		self.pitch_scale = 1/2**(abs(root_offset)/12.0)
	else:
		self.pitch_scale = 2**(root_offset/12.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
