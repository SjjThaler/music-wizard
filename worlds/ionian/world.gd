extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var toneguesser = $ToneGuesser
	var c1 = {
		"type" : "interval",
		"count" : 1,
		"range" : 2,
		"scale" : "ionian"
	}
	toneguesser.start_challenge(c1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
