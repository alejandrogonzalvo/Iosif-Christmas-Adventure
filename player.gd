extends CharacterBody3D

@export var walk_speed = 5.0
@export var run_speed = 9.0  # Iosif is fast!
@export var jump_velocity = 4.5

@export var view_camera: Camera3D 

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta):
	# 1. Add Gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	# 2. Handle Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity
		
	# 3. Determine Speed
	var current_speed = walk_speed
	if Input.is_action_pressed("Sprint"):
		current_speed = run_speed
		
		
	# 4. Get Input Direction
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (Vector3(input_dir.x, 0, input_dir.y)).normalized()
	# 5. Move AND Rotate the Player
	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
		
		var target_look = global_position + direction
		target_look.y = global_position.y
		look_at(target_look, Vector3.UP)
		
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		
	# 6. Camera FOV Effect
	if view_camera: 
		if Input.is_action_pressed("Sprint"):
			view_camera.fov = lerp(view_camera.fov, 85.0, delta * 5) 
		else:
			view_camera.fov = lerp(view_camera.fov, 75.0, delta * 5)

	move_and_slide()
