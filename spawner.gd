extends Node2D

@onready var timer = $spawn_timer

@export var target_scene : PackedScene

var current_level = 1

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	if (keeping_score.level == 2):
		timer.wait_time = 0.8
		print(keeping_score.level)
	if (keeping_score.level == 3):
		timer.wait_time = 0.6
	if (keeping_score.level == 4):
		timer.wait_time = 0.4
	if (keeping_score.level == 5):
		timer.wait_time = 0.2
	pass
		
	


func _on_spawn_timer_timeout() -> void:
	var target = target_scene.instantiate()
	get_parent().add_child(target)
