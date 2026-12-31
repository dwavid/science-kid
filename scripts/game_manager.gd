extends Node

var score = 0
var health = 100
var oxygen = 100

# HUD label controllers
@onready var score_label = $HUD/HUDControl/ScoreLabel
@onready var ox_level_label: Label = $HUD/HUDControl/OxLevelLabel

@onready var timer: Timer = $Timer

# Sounds
@onready var collect_sound: AudioStreamPlayer = $CollectSound
@onready var death_sound: AudioStreamPlayer = $DeathSound
@onready var oxygen_sound: AudioStreamPlayer = $OxygenSound

func add_points(value: int = 1):
	score += value
	score_label.text = str(score)

func play_sound(stream: AudioStream) -> void:
	collect_sound.stream = stream
	collect_sound.play()

func add_oxygen():
	if oxygen >= 80:
		oxygen = 100
	else:
		oxygen += 20
	oxygen_sound.play()
	ox_level_label.text = str(oxygen)
	update_oxygen_color()

func update_oxygen_color():
	if oxygen <= 10:
		ox_level_label.add_theme_color_override("font_color", Color(1.0, 0.0, 0.0, 1.0))
	elif oxygen <= 25:
		ox_level_label.add_theme_color_override("font_color", Color(1.0, 0.5, 0.0, 1.0))
	elif oxygen <= 50:
		ox_level_label.add_theme_color_override("font_color", Color(1.0, 1.0, 0.0, 1.0))
	else:
		ox_level_label.add_theme_color_override("font_color", Color(0.0, 1.0, 0.0, 1.0))
	
func set_health(num):
	health = num
	if health == 0:
		death_sound.play()

func _on_timer_timeout() -> void:
	if oxygen > 0:
		oxygen -= 1
		ox_level_label.text = str(oxygen)
		update_oxygen_color()
	else:
		set_health(0)
		ox_level_label.text = str(oxygen)
		timer.stop()
		await get_tree().create_timer(2.0).timeout
		get_tree().reload_current_scene()
