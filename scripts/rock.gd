extends Area2D

var is_collecting = false

@onready var game_manager: Node = %GameManager
@export var point_value: int = 1  # set this per-scene in the Inspector
@export var collect_sound: AudioStream  # assign the .wav in the Inspector

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not is_collecting:
		is_collecting = true
		game_manager.add_points(point_value)
		game_manager.play_sound(collect_sound)
		queue_free()
