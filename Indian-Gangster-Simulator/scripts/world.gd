extends Node3D

const TUK_TUK_SCENE := preload("res://scenes/tuk_tuk.tscn")
var player: CharacterBody3D
var tuk_tuk: Node3D
var mission_index := 0
var mission_target := Vector3(0, 0, -38)
var mission_marker: MeshInstance3D
var hud_label: Label
var prompt_label: Label
var mission_label: Label
var mission_names := [
	"Deliver supplies to the old bazaar",
	"Visit the riverside community centre",
	"Pick up a parcel near Central Station",
	"Reach the hilltop viewpoint",
	"Take festival decorations to the market",
	"Visit the mechanic in Naya Bazaar"
]

func _ready() -> void:
	GameData.load_game()
	randomize()
	player = get_node("Player")
	_create_city()
	_create_tuk_tuk(Vector3(5, 0.5, 5))
	_create_mission_marker()
	_create_hud()
	_update_mission_text()
	_update_hud_text()

func _process(_delta: float) -> void:
	if player == null or tuk_tuk == null:
		return
	var actor_position: Vector3 = tuk_tuk.global_position if bool(tuk_tuk.get("driving")) else player.global_position
	if not tuk_tuk.driving and player.global_position.distance_to(tuk_tuk.global_position) < 3.2:
		prompt_label.text = "Press E to drive the tuk-tuk"
	elif tuk_tuk.driving:
		prompt_label.text = "WASD drive  •  E exit"
	else:
		prompt_label.text = "Explore the city and follow the gold marker"
	if actor_position.distance_to(mission_target) < 4.0:
		_complete_mission()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and not tuk_tuk.driving:
		if player.global_position.distance_to(tuk_tuk.global_position) < 3.2:
			tuk_tuk.call("enter_vehicle", player)

func _create_city() -> void:
	var ground := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(180, 180)
	ground.mesh = plane
	var ground_mat := StandardMaterial3D.new()
	ground_mat.albedo_color = Color("#64765a")
	ground.material_override = ground_mat
	add_child(ground)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, -25, 0)
	sun.light_energy = 1.1
	add_child(sun)
	var env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	env.environment = environment
	add_child(env)
	for x in range(-5, 6):
		for z in range(-5, 6):
			if abs(x) < 2 and abs(z) < 2:
				continue
			_create_building(Vector3(x * 13.0, 0, z * 13.0), 5.0 + float((x * z + 20) % 8), 5.0 + float(abs(x + z) % 5))
	_create_road(Vector3(0, 0.03, 0), Vector2(180, 9))
	_create_road(Vector3(0, 0.04, 18), Vector2(180, 7))
	_create_road(Vector3(0, 0.04, -18), Vector2(180, 7))
	_create_road(Vector3(18, 0.05, 0), Vector2(7, 180))

func _create_building(pos: Vector3, height: float, width: float) -> void:
	var building := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(width, height, width)
	building.mesh = mesh
	building.position = pos + Vector3(0, height / 2.0, 0)
	var mat := StandardMaterial3D.new()
	var palette := [Color("#c78b62"), Color("#d6c09a"), Color("#8d9e9a"), Color("#b66f54")]
	mat.albedo_color = palette[randi() % palette.size()]
	building.material_override = mat
	add_child(building)
	var body := StaticBody3D.new()
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = mesh.size
	collision.shape = shape
	body.add_child(collision)
	body.position = building.position
	add_child(body)

func _create_road(pos: Vector3, size: Vector2) -> void:
	var road := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(size.x, 0.08, size.y)
	road.mesh = mesh
	road.position = pos
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color("#30363b")
	road.material_override = mat
	add_child(road)

func _create_tuk_tuk(pos: Vector3) -> void:
	tuk_tuk = TUK_TUK_SCENE.instantiate()
	tuk_tuk.position = pos
	add_child(tuk_tuk)
	var paint := StandardMaterial3D.new()
	paint.albedo_color = Color("#e4b72f")
	tuk_tuk.get_node("Body").material_override = paint

func _create_mission_marker() -> void:
	mission_marker = MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = 1.8
	mesh.bottom_radius = 1.8
	mesh.height = 0.18
	mission_marker.mesh = mesh
	mission_marker.position = mission_target + Vector3.UP * 0.15
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color("#e6b85c")
	mat.emission_enabled = true
	mat.emission = Color("#e6b85c")
	mission_marker.material_override = mat
	add_child(mission_marker)

func _create_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud_label = Label.new()
	hud_label.position = Vector2(18, 18)
	hud_label.add_theme_color_override("font_color", Color.WHITE)
	hud_label.add_theme_font_size_override("font_size", 16)
	layer.add_child(hud_label)
	mission_label = Label.new()
	mission_label.position = Vector2(18, 72)
	mission_label.add_theme_color_override("font_color", Color("#f4d58a"))
	mission_label.add_theme_font_size_override("font_size", 18)
	layer.add_child(mission_label)
	prompt_label = Label.new()
	prompt_label.position = Vector2(18, 112)
	prompt_label.add_theme_color_override("font_color", Color("#ffffff"))
	layer.add_child(prompt_label)
	var save_button := Button.new()
	save_button.text = "SAVE"
	save_button.position = Vector2(18, 154)
	save_button.pressed.connect(func(): GameData.save_game(); _show_notice("Game saved"))
	layer.add_child(save_button)
	var menu_button := Button.new()
	menu_button.text = "MENU"
	menu_button.position = Vector2(100, 154)
	menu_button.pressed.connect(func(): GameData.save_game(); Input.mouse_mode = Input.MOUSE_MODE_VISIBLE; get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
	layer.add_child(menu_button)

func _update_mission_text() -> void:
	mission_label.text = "OBJECTIVE  •  " + mission_names[mission_index % mission_names.size()] + "\nReach the gold marker"

func _complete_mission() -> void:
	GameData.player_cash += 250
	GameData.completed_missions.append("city_task_" + str(mission_index + 1))
	mission_index += 1
	mission_target = Vector3(float((mission_index % 4) * 18 - 27), 0, float(-38 - (mission_index % 5) * 17))
	mission_marker.position = mission_target + Vector3.UP * 0.15
	_update_mission_text()
	_update_hud_text()
	_show_notice("Task completed  •  +₹250")

func _show_notice(message: String) -> void:
	hud_label.text = message

func _update_hud_text() -> void:
	hud_label.text = "NAYA MUMBAI  •  " + GameData.game_mode.to_upper() + "  •  CASH ₹" + str(GameData.player_cash) + "\nWASD move  |  Shift sprint  |  Space jump  |  E interact  |  Esc release mouse"
