extends CharacterBody2D


const SPEED = 60.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.d
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		velocity.x = direction * SPEED
		$AnimatedSprite2D.play("walking")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		$AnimatedSprite2D.stop()

	if direction > 0:
		$AnimatedSprite2D.flip_h = false
		$GrabRay.target_position.x = 20
		last_direction = 1.0
	elif direction < 0:
		$AnimatedSprite2D.flip_h = true
		$GrabRay.target_position.x = -20
		last_direction = -1.0
	
	if Input.is_action_just_pressed("ui_grab"):
		if held_object:
			held_object.freeze = false
			held_object.collision_layer = held_object_layer
			held_object.collision_mask = held_object_mask
			held_object.linear_velocity = Vector2(last_direction * 200, -200)
			held_object = null
		else:
			if $GrabRay.is_colliding():
				var collider = $GrabRay.get_collider()
				if collider.is_in_group("grabbable"):
					held_object = collider
					held_object_layer = held_object.collision_layer
					held_object_mask = held_object.collision_mask
					held_object.collision_layer = 0
					held_object.collision_mask = 0
					held_object.freeze = true
	
	if held_object:
		held_object.global_position = global_position + Vector2(0, -20)

	move_and_slide()

var held_object: RigidBody2D = null
var held_object_layer: int = 0
var held_object_mask: int = 0
var last_direction: float = 1.0
