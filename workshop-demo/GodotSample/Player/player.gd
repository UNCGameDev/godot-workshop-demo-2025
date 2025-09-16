extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -250.0

@onready var sprite = $AnimatedSprite2D 

func _process(delta: float) -> void:
	if velocity.x != 0:
		sprite.play("walk")
	else:
		sprite.play("idle")
	if !is_on_floor():
		sprite.play("jump")
		
	if velocity.x >= 0:
		sprite.flip_h = false
	else:
		sprite.flip_h = true

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
