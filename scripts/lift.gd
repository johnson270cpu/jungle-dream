extends CharacterBody2D

@export var speed: float = 100.0
var direction := Vector2(0, -1) # starts going up

func _physics_process(delta):
	var velocity = direction * speed
	var collision = move_and_collide(velocity * delta)

	if collision:
		# Reverse direction only if it's NOT the player
		if collision.get_collider() is TileMap:
			direction *= -1
