extends Node


var score = 0
var level = 1

func _process(delta: float) -> void:
	if (score >= 500):
		level = 2
		pass
	if (score >= 1500):
		level = 3
		pass
	if (score >= 3000):
		level = 4
		pass
	if (score >= 5000):
		level = 5
