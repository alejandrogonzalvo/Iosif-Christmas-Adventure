extends Node3D

# --- CONFIGURATION ---
@export var target_level: PackedScene 

@export var level_name: String = "Level Name"

var is_player_inside = false
@onready var label = $Label3D  

func _ready():
	label.text = "Press 'E' to enter\n" + level_name
	label.visible = false

func _process(delta):
	if is_player_inside and Input.is_action_just_pressed("Interact"):
		enter_level()
sa
func enter_level():
	if target_level:
		print("Loading level: " + level_name)
		get_tree().change_scene_to_packed(target_level)
	else:
		print("ERROR: No level scene assigned to this portal!")

func _on_area_3d_body_entered(body):
	if body.name == "Player":
		is_player_inside = true
		label.visible = true

func _on_area_3d_body_exited(body):
	if body.name == "Player":
		is_player_inside = false
		label.visible = false
