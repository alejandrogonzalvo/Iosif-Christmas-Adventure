extends Camera3D

@export var target_to_follow: Node3D

@export var smooth_speed: float = 5

var offset: Vector3

func _ready():
	if target_to_follow:
		offset = global_position - target_to_follow.global_position

func _physics_process(delta):
	if target_to_follow:
		var target_pos = target_to_follow.global_position + offset
		
		global_position = global_position.lerp(target_pos, smooth_speed * delta)
