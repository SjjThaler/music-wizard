extends CharacterBody2D

var hp = 500
var battle_active = false

func _ready():
	var area = $Area2D
	area.connect("body_entered", _on_body_entered)
	area.connect("body_exited", _on_body_exited)
	var tone_guesser = $"../ToneGuesser"
	tone_guesser.connect("correct_guess", _on_correct_guess)

func _on_body_entered(body: Node2D) -> void:
	if body == self:
		return
	battle_active = true

func _on_body_exited(_body: Node2D) -> void:
	battle_active = false
	
func _on_correct_guess():
	if battle_active:
		take_damage()

func take_damage():
	hp -= 20
	print(hp)
	if hp <= 0:
		queue_free()
		
