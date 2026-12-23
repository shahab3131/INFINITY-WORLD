
extends CharacterBody3D

@export var speed: float = 5.0
@export var jump_velocity: float = 5.0

var joystick_input: Vector2 = Vector2.ZERO
var gravity: float = 9.8

func _physics_process(delta: float) -> void:

	var input_dir := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
        "move_backward"
	)

	input_dir += joystick_input
	input_dir = input_dir.limit_length(1.0)

	var direction := Vector3(input_dir.x, 0, input_dir.y)

	if direction.length() > 0:
		direction = direction.normalized()
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
