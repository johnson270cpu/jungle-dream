extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const GRAVITY = 900.0

@onready var sprite = $AnimatedSprite2D  # THIS is the key change

	
func _physics_process(delta: float) -> void:
	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Move left/right
	var direction = 0
	if Input.is_action_pressed("left"):
		direction -= 0.7
		sprite.play("run")
	else:
		sprite.play("idle")
	if Input.is_action_pressed("right"):
		direction += 0.7
		sprite.play("run")
	else:
		sprite.play("idle")
	velocity.x = direction * SPEED
	

	# Flip the animated sprite horizontally
	if direction != 0:
		sprite.flip_h = direction < 0  # true = face left, false = face right

	# Move the player
	move_and_slide()
