extends Node3D
@onready var intro_label: Label3D = $"intro label"
@onready var thrust_label: Label3D = $"thrust label"
@onready var gpu_particles_3d: GPUParticles3D = $"../Thruster Flame/GPUParticles3D"
@onready var gpu_particles_3d_2: GPUParticles3D = $"../Thruster Flame/GPUParticles3D2"
@onready var gpu_particles_3d_3: GPUParticles3D = $"../Thruster Flame/GPUParticles3D3"
@onready var gpu_particles_3d_4: GPUParticles3D = $"../Thruster Flame/GPUParticles3D4"
@onready var gpu_particles_3d_5: GPUParticles3D = $"../Thruster Flame/GPUParticles3D5"
@onready var plane: MeshInstance3D = $"../test tile tex/Plane"
@onready var plane_001: MeshInstance3D = $"../test tile tex/Plane_001"
@onready var plane_002: MeshInstance3D = $"../test tile tex/Plane_002"

const intro_1 = "*Controllers VERY recommended*
Controls (for ps4 controller/keyboard):
Left joystick/wasd - Push in a direction
Right Bumper/R - Respawn
X/space - Grab onto a net
Square/shift - Interact/Next Message"
const intro_1_2 = "*Controllers VERY recommended*
Controls (for ps4 controller/keyboard):
Left joystick/wasd - Push in a direction
Right Bumper/R - Respawn
X/space - Grab onto a net
*Square/shift - Interact/Next Message*"
const intro_2 = "Your Goal:
Descend to the planet below, using the lander in the middle of the ship
Step One:
Stop the ship by turning off the thrusters at the base of the ship"
const thrust_1 = "press 'Square' to shut off the thrusters, and stop the ship"
const thrust_2 = "Step Two:
Enter the lander in the centre of the ship, and descend onto the planet"
var ship_speed = 0.005
var intro_selection = 1
var thrust_selection = 0
var in_thrust_pc = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	intro_label.text = intro_1
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	print(ship_speed)
	if thrust_selection > 1:
		if not(ship_speed - 0.00001 == 0 or ship_speed - 0.00001 < 0):
			ship_speed -= 0.000035
		else:
			ship_speed = 0
	plane.material_override.uv1_offset.y -= ship_speed
	plane_001.material_override.uv1_offset.y -= ship_speed
	plane_002.material_override.uv1_offset.y -= ship_speed
	if Input.is_action_just_pressed("square"):
		intro_selection += 1
	if Input.is_action_just_pressed("square") and in_thrust_pc == true:
		thrust_selection += 1
		gpu_particles_3d.emitting = false
		gpu_particles_3d_2.emitting = false
		gpu_particles_3d_3.emitting = false
		gpu_particles_3d_4.emitting = false
		gpu_particles_3d_5.emitting = false
	if intro_selection == 1 and intro_label.text == intro_1_2:
		intro_label.text = intro_1
	elif intro_selection == 1 and intro_label.text == intro_1:
		intro_label.text = intro_1_2
	if intro_selection == 2:
		intro_label.text = intro_2
	if thrust_selection == 1:
		thrust_label.text = thrust_1
	if thrust_selection == 2:
		thrust_label.text = thrust_2
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		in_thrust_pc = true
		if thrust_selection == 0:
			thrust_selection += 1
func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		in_thrust_pc = false
