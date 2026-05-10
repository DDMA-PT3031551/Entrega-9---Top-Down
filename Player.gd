# Movimentação Top-Down com AnimatedSprite2D
extends CharacterBody2D


const SPEED        := 150.0  # pixels por segundo
const SPRINT_SPEED := 300.0  # velocidade ao correr (Shift)


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var camera: Camera2D = $Camera2D

# Guarda a última direção para o idle
var last_direction := "down"


func _physics_process(_delta: float) -> void:
	var direction := Vector2.ZERO

	
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up",   "move_down")

	
	var current_speed := SPRINT_SPEED if Input.is_action_pressed("sprint") else SPEED

	
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		velocity  = direction * current_speed
		_update_animation(direction, true)
	else:
		velocity = Vector2.ZERO
		_update_animation(Vector2.ZERO, false)

	move_and_slide()



func _update_animation(dir: Vector2, moving: bool) -> void:
	if moving:
		# Determina a direção dominante nas diagonais
		if abs(dir.y) >= abs(dir.x):
			last_direction = "down" if dir.y > 0 else "up"
		else:
			last_direction = "right" if dir.x > 0 else "left"

		animated_sprite.play("walk_" + last_direction)
	else:
		animated_sprite.play("idle_" + last_direction)
