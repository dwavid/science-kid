extends Node

# How many space rock points the mission needs (change it in the Inspector)
@export var rock_goal: int = 50

var score = 0
var mission_complete = false
var health = 100
var oxygen = 100

# HUD label controllers
@onready var score_label = $HUD/HUDControl/ScoreLabel
@onready var ox_level_label: Label = $HUD/HUDControl/OxLevelLabel
@onready var message_label: Label = $HUD/HUDControl/MessageLabel
@onready var flash: ColorRect = $HUD/HUDControl/Flash

@onready var timer: Timer = $Timer

# Sounds
@onready var collect_sound: AudioStreamPlayer = $CollectSound
@onready var death_sound: AudioStreamPlayer = $DeathSound
@onready var oxygen_sound: AudioStreamPlayer = $OxygenSound

func _ready() -> void:
	update_score_label()
	show_message("Mission: collect %d space rocks\nthen find the teleporter!" % rock_goal, 4.0)

func add_points(value: int = 1):
	score += value
	update_score_label()

func update_score_label():
	score_label.text = "%d/%d" % [score, rock_goal]

# Shows text in the middle of the screen. With 0 seconds it stays up.
func show_message(text: String, seconds: float = 0.0):
	message_label.text = text
	message_label.show()
	if seconds > 0.0:
		await get_tree().create_timer(seconds).timeout
		# Don't hide a newer message
		if message_label.text == text:
			message_label.hide()

func try_teleport(player: CharacterBody2D):
	if mission_complete or health == 0:
		return
	if score < rock_goal:
		show_message("You need %d more space rocks!" % (rock_goal - score), 2.5)
		return

	mission_complete = true
	timer.stop()
	player.set_physics_process(false)
	player.velocity = Vector2.ZERO
	player.get_node("AnimatedSprite2D").play("idle2")
	oxygen_sound.play()

	# Flash white, move to the base while the screen is covered, then fade back in
	var fade_out := create_tween()
	fade_out.tween_property(flash, "color:a", 1.0, 0.4)
	await fade_out.finished
	player.global_position = get_node("%BaseArrival").global_position
	var camera: Camera2D = player.get_node("Camera2D")
	camera.reset_smoothing()
	var fade_in := create_tween()
	fade_in.tween_property(flash, "color:a", 0.0, 0.6)
	await fade_in.finished

	show_message("Mission complete!\nYou brought back %d space rocks." % score)
	await get_tree().create_timer(5.0).timeout
	get_tree().reload_current_scene()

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
