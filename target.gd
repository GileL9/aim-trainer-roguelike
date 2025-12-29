extends Node2D

@onready var sprite = $Area2D/Sprite2D
@onready var timer = $Area2D/death_timer
@onready var spawn_timer = $Area2D/spawn_timer
@onready var label = $"../../background/Label"

@onready var collision = $Area2D/CollisionShape2D
@onready var hm_sprite = $hit_marker_sprite

@export var sfx_hitmarker : AudioStream
var current_level = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hm_sprite.visible = false
	timer.start()
	#sprite.scale = Vector2(2,2)
	var randomX = randi_range(64, 656)
	var randomY = randi_range(64, 656)
	self.position = Vector2(randomX,randomY)
	#print(self.position)
	pass 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if keeping_score.level == 3:
		timer.wait_time = 0.8
	if keeping_score.level == 5:
		timer.wait_time = 0.5
		pass
	if timer.is_stopped():
		self.queue_free()
		pass

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		var mouse_pos = to_local(get_viewport().get_mouse_position())
		
		keeping_score.score = keeping_score.score + 100
		#play animation here and sound effect
		play_hitmarker(mouse_pos)
		collision.queue_free()
		#play animation
	pass # Replace with function body.


func play_hitmarker(mouse_pos):
	load_sfx(sfx_hitmarker)
	%sfx_player.play()
	hm_sprite.visible = true
	hm_sprite.position = mouse_pos
	pass


func load_sfx(sfx_to_load):
	if %sfx_player.stream != sfx_to_load:
		%sfx_player.stop()
		%sfx_player.stream = sfx_to_load


func _on_sfx_player_finished() -> void:
	self.queue_free()
	pass # Replace with function body.
