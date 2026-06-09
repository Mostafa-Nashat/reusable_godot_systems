class_name Movement_tools
extends Node

@export var jump_height: float
@export var time_to_peak: float
@export var edge_coyote: Timer
@export var land_coyote: Timer


@onready var jump_power = (2 * jump_height) / time_to_peak
@onready var gravity = (2 * jump_height) / (time_to_peak * time_to_peak)

func change_jump(jump_height: float, time_to_peak: float):
	jump_power = (2 * jump_height) / time_to_peak
	gravity = (2 * jump_height) / (time_to_peak * time_to_peak)

func apply_gravity(node: CharacterBody2D):
	var delta := get_physics_process_delta_time()
	node.velocity.y += gravity * delta

func set_edge_coyote_timer():
	edge_coyote.start()

func check_land_coyote(node: CharacterBody2D):
	if not land_coyote.is_stopped():
		jump(node)

func jump(node: CharacterBody2D):
	if node.is_on_floor() or !edge_coyote.is_stopped():
		node.velocity.y = -jump_power 
		edge_coyote.stop()
		return
	land_coyote.start()

func air_jump(node: CharacterBody2D):
	node.velocity.y = -jump_power

func accelerateX(node: CharacterBody2D, target_velocity: float, acceleration):
	node.velocity.x = lerpf(node.velocity.x, target_velocity, acceleration)

func decelerateX(node: CharacterBody2D, target_velocity: float, deceleration):
	node.velocity.x = lerpf(node.velocity.x, target_velocity, deceleration)
