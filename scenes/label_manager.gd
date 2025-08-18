extends Node3D
@onready var intro_label: Label3D = $"intro label"
@onready var interact_next_message: Label3D = $"Interact_Next Message"
@onready var thrust_label: Label3D = $"thrust label"
@onready var gpu_particles_3d: GPUParticles3D = $"../Thruster Flame/GPUParticles3D"
@onready var gpu_particles_3d_2: GPUParticles3D = $"../Thruster Flame/GPUParticles3D2"
@onready var gpu_particles_3d_3: GPUParticles3D = $"../Thruster Flame/GPUParticles3D3"
@onready var gpu_particles_3d_4: GPUParticles3D = $"../Thruster Flame/GPUParticles3D4"
@onready var gpu_particles_3d_5: GPUParticles3D = $"../Thruster Flame/GPUParticles3D5"
@onready var plane: MeshInstance3D = $"../test tile tex/Plane"
@onready var plane_001: MeshInstance3D = $"../test tile tex/Plane_001"
@onready var plane_002: MeshInstance3D = $"../test tile tex/Plane_002"
@onready var lander_label: Label3D = $"lander label"
@onready var dome_pc_label: Label3D = $"dome pc label"
@onready var descent_start_timer: Timer = $"lander label/descent start timer"
@onready var top_left: Label3D = $"top left"


const lander_0 = "go stop the ship before starting the Lander"
const lander_1 = "Click 'Square' to insert keycard"
const lander_2 = "ACCESS DENIED"
const lander_3 = "Click 'Square' to insert keycard"
const lander_4 = "ACCESS GRANTED"
const lander_5 = "...Descending..."

var lander_selection = -1
var in_lander_pc = false
var timeroneshotthing = 0

const intro_1 = "You are stuck on a spaceship orbiting a planet, you need to
navigate in zero-G, so you have to jump between nets in your ship.
You press and hold 'Space' to grip a net, and while grabbed on, you
can use WASD to move, and if you release 'Space' while in motion,
you go flying, and you can't move until you grab another net
Press 'R' to reset location
Shift - Interact/Next Message"
const intro_2 = "Your Goal:
Descend to the planet below, using the Lander in the middle of the ship
Step One:
Stop the ship by turning off the thrusters at the base of the ship"
const thrust_1 = "press 'Square' to shut off the thrusters, and stop the ship"
const thrust_2 = "Step Two:
Enter the Lander in the centre of the ship, and descend onto the planet"

var ship_speed = 0.005
var intro_selection = 1
var thrust_selection = 0
var in_thrust_pc = false

@onready var timer: Timer = $Timer
var intro_colour = "ffffff"
var in_dome_pc = false
const dome_1 = "Press 'Square' to turn on the PC"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	intro_label.text = intro_1
	timer.start()
	if Global.stage == 4:
		gpu_particles_3d.visible = false
		gpu_particles_3d_2.visible = false
		gpu_particles_3d_3.visible = false
		gpu_particles_3d_4.visible = false
		gpu_particles_3d_5.visible = false
		lander_selection = 3
		dome_pc_label.text = "You now have Lander access,
		descend to the planet below to complete your task"
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	print(in_lander_pc)
	if thrust_selection > 1:
		if not(ship_speed - 0.00001 == 0 or ship_speed - 0.00001 < 0):
			ship_speed -= 0.000035
		else:
			ship_speed = 0
	if not(Global.stage > 3):
		plane.material_override.uv1_offset.y -= ship_speed
		plane_001.material_override.uv1_offset.y -= ship_speed
		plane_002.material_override.uv1_offset.y -= ship_speed
	if Input.is_action_just_released("square"):
		if Global.stage == 1:
			intro_selection = 2
	if Input.is_action_just_released("square") and in_thrust_pc == true:
		if Global.stage == 1:
			Global.stage = 2
		thrust_selection += 1
		lander_label.text = ""
		gpu_particles_3d.emitting = false
		gpu_particles_3d_2.emitting = false
		gpu_particles_3d_3.emitting = false
		gpu_particles_3d_4.emitting = false
		gpu_particles_3d_5.emitting = false
	if intro_selection == 1:
		intro_label.text = intro_1
	if intro_selection == 2:
		intro_label.text = intro_2
		interact_next_message.visible = false
	if thrust_selection == 1:
		thrust_label.text = thrust_1
	if thrust_selection == 2:
		thrust_label.text = thrust_2







	if in_lander_pc == true and Global.stage < 2:
		lander_selection = 0
	if in_lander_pc == true and Global.stage == 2:
		if lander_selection < 0:
			lander_selection = 1
	if in_lander_pc == true and Global.stage == 2 and Input.is_action_just_pressed("square"):
		if lander_selection == 1:
			lander_selection = 2
			Global.stage += 1
			lander_label.modulate = Color(1.0, 0.0, 0.0)
			top_left.visible = true
	if Global.stage == 4 and lander_label.text == lander_2:
		lander_selection = 3
		lander_label.modulate = Color(1.0, 1.0, 1.0)
		top_left.visible = false
	if lander_selection == 3 and in_lander_pc == true and Input.is_action_just_pressed("square"):
		lander_selection = 4
		descent_start_timer.start()





	if lander_selection == 2 or lander_selection == 4:
		if lander_selection == 2:
			lander_label.modulate = Color(1.0, 0.0, 0.0)
		if lander_selection == 4:
			lander_label.modulate = Color(0.0, 1.0, 0.0)
	else:
		lander_label.modulate = Color(1.0, 1.0, 1.0)
	
	##apply the lander selection
	if lander_selection == 0 and in_lander_pc == true:
		lander_label.text = lander_0
	if lander_selection == 0 and in_lander_pc == false:
		lander_label.text = ""
	if lander_selection == 1:
		lander_label.text = lander_1
	if lander_selection == 2:
		lander_label.text = lander_2
	if lander_selection == 3:
		lander_label.text = lander_3
	if lander_selection == 4:
		lander_label.text = lander_4
	if lander_selection == 5:
		lander_label.text = lander_5





	if in_dome_pc == true and Global.stage == 3:
		dome_pc_label.text = dome_1
		if Input.is_action_just_released("square"):
			get_tree().change_scene_to_file("res://scenes/pc screen.tscn")






func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		in_thrust_pc = true
		if thrust_selection == 0:
			thrust_selection += 1


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		in_thrust_pc = false


func _on_lander_hitbox_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		in_lander_pc = true
		if lander_selection == 0:
			lander_selection += 1


func _on_lander_hitbox_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		in_lander_pc = false


func _on_timer_timeout() -> void:
	timer.start()
	if interact_next_message.modulate == Color(0.9804, 1.0, 0.3608, 1.0):
		interact_next_message.modulate = Color(1.0, 1.0, 1.0, 1.0)
	else:
		interact_next_message.modulate = Color(0.9804, 1.0, 0.3608, 1.0)


func _on_pc_hit_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		in_dome_pc = true


func _on_pc_hit_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		in_dome_pc = false


func _on_descent_start_timer_timeout() -> void:
	lander_selection = 5
	Global.descending = true
	Global.near_thrust = true
	Global.extra_thrust = true
