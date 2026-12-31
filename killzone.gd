extends Area2D

@onready var timer = $Timer
@onready var game_manager: Node = %GameManager
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _on_body_entered(body):
	if body.is_in_group("player"):
		game_manager.set_health(0)
		audio_stream_player.play()
		timer.start()


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene() 
