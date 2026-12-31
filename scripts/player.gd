extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
var is_dying = false


@onready var game_manager: Node = %GameManager
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _physics_process(delta: float) -> void:
	
	# Handle death
	if game_manager.health == 0 and not is_dying:
		is_dying = true
		set_physics_process(false)
		$CollisionShape2D.set_deferred("disabled", true)
		animated_sprite.play("zoop")
		await animated_sprite.animation_finished
		return
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		audio_stream_player.play()
		velocity.y = JUMP_VELOCITY

	# Get the input direction 
	var direction := Input.get_axis("move_left", "move_right")
	
	# Flip the sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle2")
		else:
			animated_sprite.play("run2")
	else:
		animated_sprite.play("jump2")
	
	
	# Handle movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
