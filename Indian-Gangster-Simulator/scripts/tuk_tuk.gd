extends CharacterBody3D

@export var acceleration := 12.0
@export var max_speed := 15.0
@export var turn_speed := 1.8

var driver: CharacterBody3D
var driving := false
var speed := 0.0
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/Camera3D

func _ready() -> void:
	add_to_group("tuk_tuk")

func _unhandled_input(event: InputEvent) -> void:
	if not driving:
		return
	if event.is_action_pressed("pause") or event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var sensitivity: float = GameData.mouse_sensitivity
		camera_pivot.rotate_y(-event.relative.x * sensitivity)
		var vertical_sign := 1.0 if GameData.invert_mouse_y else -1.0
		camera_pivot.rotate_x(event.relative.y * sensitivity * vertical_sign)
		camera_pivot.rotation.x = clampf(camera_pivot.rotation.x, deg_to_rad(-48.0), deg_to_rad(12.0))
	elif event is InputEventMouseButton and event.pressed and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	if driving:
		if Input.is_action_pressed("vehicle_brake"):
			speed = move_toward(speed, 0.0, acceleration * 2.5 * delta)
		else:
			var throttle := Input.get_action_strength("move_forward") - Input.get_action_strength("move_back")
			speed = move_toward(speed, throttle * max_speed, acceleration * delta)
		var steer := Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
		if absf(speed) > 0.2:
			rotate_y(steer * turn_speed * delta * signf(speed))
		var forward := -global_transform.basis.z
		velocity.x = forward.x * speed
		velocity.z = forward.z * speed
		if Input.is_action_just_pressed("interact"):
			_exit_vehicle()
	else:
		velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
		velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)
	move_and_slide()

func enter_vehicle(player: CharacterBody3D) -> void:
	if driving:
		return
	driver = player
	driving = true
	player.set("active", false)
	player.visible = false
	player.global_position = global_position
	camera.current = true
	camera_pivot.rotation = Vector3(deg_to_rad(-16.0), 0.0, 0.0)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _exit_vehicle() -> void:
	if driver == null:
		return
	driving = false
	driver.set("active", true)
	driver.visible = true
	driver.global_position = global_position + global_transform.basis.x * 2.0 + Vector3.UP
	driver.velocity = Vector3.ZERO
	driver.get_node("CameraPivot/SpringArm3D/Camera3D").current = true
	driver = null
	speed = 0.0
