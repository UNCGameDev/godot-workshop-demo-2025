extends Node2D

var score = 0

@onready var label = $Score

func update_score(value):
	score += 1

func _process(delta: float) -> void:
	label.text = "Score: " + str(score)
