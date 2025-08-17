extends RigidBody3D
@onready var camera_rig: Marker3D = $CameraRig
@onready var camera_3d: Camera3D = $CameraRig/Camera3D
@onready var stranded_label: Label = $"../Label manager/CanvasLayer/stranded label"
@onready var lander: Node3D = $"../Lander"
@onready var player: Node3D = $player
@onready var lander_label: Label3D = $"../Label manager/lander label"
@onready var descent_post_camera_timer: Timer = $"../descent post camera timer"
@onready var descent_timer: Timer = $"../descent timer"



var going_down = false
var in_killbox = false
var SPEED = 3
var input_dir = Vector2(0,0)
var touching_wall = false
var direction
var in_net = true
var camera_speed = 0
var camera_height = 16
var timer_started = false
func _ready() -> void:
	camera_3d.position.y = 6.651
	camera_rig.top_level = true
	if Global.stage == 4:
		position.x = 16.884
func _process(_delta: float) -> void:
	if Global.extra_thrust == true:
		camera_height = 32
		camera_speed = 0.06
	else:
		camera_height = 16
		camera_speed = 0.02
	
	print(going_down)
	
	if Global.near_thrust == true:
		if camera_3d.position.y < camera_height:
			camera_3d.position.y += camera_speed
		if Global.extra_thrust == true:
			if timer_started == false:
				descent_post_camera_timer.start()
				timer_started = true
			if going_down == true:
				lander.position.y -= camera_speed
				player.position.y -= camera_speed
				lander_label.position.y -= camera_speed

	if Global.near_thrust == false:
		if camera_3d.position.y > 6.651:
			camera_3d.position.y -= camera_speed

	camera_rig.global_transform.origin = global_transform.origin
	if Input.is_action_pressed("x") and in_net == true:
		lock_rotation = true
		input_dir = Input.get_vector("left", "right", "up", "down")
	else:
		lock_rotation = false
	if linear_velocity.x == 0 and linear_velocity.z == 0:
		input_dir = Input.get_vector("left", "right", "up", "down")
	if touching_wall == false:
		direction = (Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and touching_wall == false or (linear_velocity.x == 0 and linear_velocity.z == 0):
		linear_velocity.x = direction.x * SPEED
		linear_velocity.z = direction.z * SPEED
	elif Input.is_action_pressed("x") and in_net == true:
		linear_velocity.x = move_toward(linear_velocity.x, 0, SPEED)
		linear_velocity.z = move_toward(linear_velocity.z, 0, SPEED)
	#finding weather your speed is low enough that you are stranded
	if (((linear_velocity.x < 0.35 and linear_velocity.x > 0) and (linear_velocity.z < 0.35 and linear_velocity.z > 0)) or ((linear_velocity.x > -0.35 and linear_velocity.x < 0) and (linear_velocity.z > -0.35 and linear_velocity.z < 0)) or ((linear_velocity.x < 0.35 and linear_velocity.x > 0) and (linear_velocity.z > -0.35 and linear_velocity.z < 0)) or ((linear_velocity.x > -0.35 and linear_velocity.x < 0) and (linear_velocity.z < 0.35 and linear_velocity.z > 0))) or in_killbox == true:
		stranded_label.visible = true
	else:
		stranded_label.visible = false
func _input(_event: InputEvent) -> void:
	pass
func _on_body_entered(_body: Node) -> void:
	touching_wall = true
#	SPEED = 0
	direction = Vector3(0,0,0)
	input_dir = Vector3(0,0,0)
func _on_body_exited(_body: Node) -> void:
	touching_wall = false
func _integrate_forces(_state: PhysicsDirectBodyState3D) -> void:
	position.y = -0.334
	linear_velocity.y = 0
	rotation.x = 0
	rotation.z = 0
	if Input.is_action_just_pressed("reset"):
		angular_velocity.y = 0
		rotation.y = 0
		position.x = -14.984
		position.z = 0.0
		linear_velocity.x = 0
		linear_velocity.y = 0
		linear_velocity.z = 0
func _on_nets_body_entered(_body: Node3D) -> void:
	in_net = true
func _on_nets_body_exited(_body: Node3D) -> void:
	in_net = false
#camera stuff
func _on_camera_zoom_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		Global.near_thrust = true
func _on_camera_zoom_body_exited(body: Node3D) -> void:
	if body.name == "Player":
		Global.near_thrust = false
#camera stuff over


func _on_descent_post_camera_timer_timeout() -> void:
	print("gsgsgsgs")
	going_down = true
	descent_timer.start()


func _on_descent_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://end.tscn")
	
	
