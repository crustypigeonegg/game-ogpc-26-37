extends CharacterBody2D
@onready var main: Node = $"../.."

@onready var weapon: Node2D = $weapon


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		main.change_paint(-20)
		velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("attack"):
		weapon.set_deferred("disabled", true)
		weapon.global_position.x += 20
		await get_tree().create_timer(0.1).timeout
		weapon.global_position.x -= 20
		weapon.set_deferred("disabled", false)

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
