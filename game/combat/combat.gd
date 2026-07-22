extends Node

enum State {EXPLORATION, BATTLE}
var state = State.EXPLORATION

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	change_state(State.BATTLE)

func change_state(new_state):
	state = new_state
	match state:
		State.EXPLORATION:
			print("Switching back to exploration mode.")
		State.BATTLE:
			print("Switching to battle mode")
