######################################################
# This script defines the major scale and implements #
# basic tone guessing functionality.                 #
######################################################
extends Node2D

signal correct_guess

var input_active = true

var challenge = {}

var scales := {
	"triad" : [0, 4, 7],
	"pentatonic" : [0, 2, 4, 7, 9],
	"chromatic" : [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
	"ionian" : [0, 2, 4, 5, 7, 9, 11, 12],
	"dorian" : [0, 2, 3, 5, 7, 9, 10, 12],
	"phrygian" : [0, 1, 3, 5, 7, 8, 10, 12],
	"lydian" : [0, 2, 4, 6, 7, 9, 11, 12],
	"myxolydian" : [0, 2, 4, 5, 7, 9, 10, 12],
	"aeolian" : [0, 2, 3, 5, 7, 8, 10, 12],
	"lokrian" : [0, 1, 3, 5, 6, 8, 10, 12]
}

var scale_pitches := {}

var target = []

func start_challenge(new_challenge: Dictionary):
	challenge = new_challenge
	if challenge["type"] == "degree":
		calc_scale()
		play_challenge()
	if challenge["type"] == "interval":
		calc_scale()
		generate_interval()
	
func calc_scale() -> void:
	if challenge["scale"] not in scales:
		push_error("Unknown scale mode!")
		return
	scale_pitches = {}
	var scale_halftones = scales[challenge["scale"]]
	for step in range(scale_halftones.size()):
		scale_pitches[KEY_1 + step] = 2**(scale_halftones[step]/12.0)
	print(scale_pitches.values())

func generate_interval() -> void:
	var mscale = scales[challenge["scale"]]
	var n1 = mscale[randi_range(0,mscale.size()-1)]
	var n2 = mscale[randi_range(0,mscale.size()-1)]
	var octave = 0
	if challenge["range"] > 1:
			octave = randi_range(0,challenge["range"] - 1)
	if octave >= 1:
			n2+=12
	var interval = abs(n1 - n2)
	
	target = []
	target.append(interval)
	
	var drone_offset = $"../Drone".root_offset
	if drone_offset < 0:
		drone_offset = 1/2**(abs(drone_offset)/12.0)
	else:
		drone_offset = 2**(drone_offset/12.0)
	
	
	var audio := $AudioStreamPlayer
	input_active = false
	audio.pitch_scale = 2**(n1/12.0) * 2**octave * drone_offset
	audio.play()
	await get_tree().create_timer(0.2).timeout
	audio.stop()
	audio.pitch_scale = 2**(n2/12.0) * 2**octave * drone_offset
	audio.play()
	await get_tree().create_timer(0.2).timeout
	audio.stop()
	input_active = true
	print(target)
	
	
func play_challenge() -> void:
	# Get the child node from the scene tree
	var audio := $AudioStreamPlayer
	target = []
	input_active = false
	var octave = 0
	for n in challenge["count"]:
		if challenge["range"] > 1:
			octave = randi_range(0,challenge["range"] - 1)
		var keys := scale_pitches.keys()
		var choice = keys.pick_random()
		var drone_offset = $"../Drone".root_offset
		if drone_offset < 0:
			drone_offset = 1/2**(abs(drone_offset)/12.0)
		else:
			drone_offset = 2**(drone_offset/12.0)
		audio.pitch_scale = scale_pitches[choice] * 2**octave * drone_offset
		target.append(choice)
		audio.play()
		await get_tree().create_timer(0.2).timeout
		audio.stop()
		await get_tree().create_timer(0.1).timeout
	input_active = true
				
func _input(event):
	if input_active == false:
		return
	# Check what the user chooses: new tone or choosing a step
	if event is InputEventKey and event.pressed and not event.is_echo():
		if not target:
			return
		if (event.keycode == target[0]):
			print("Correct guess!")
			target.remove_at(0)
			if not target:
				correct_guess.emit()
		else:
			print("Wrong!")
			play_challenge()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
