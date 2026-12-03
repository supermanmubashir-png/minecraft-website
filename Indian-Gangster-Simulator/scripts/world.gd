extends Node3D

func _ready() -> void:
	GameData.load_game()
	_create_city()
	_create_hud()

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
	_create_tuk_tuk(Vector3(5, 0.45, 5))

func _create_building(pos: Vector3, height: float, width: float) -> void:
	var building := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(width, height, width)
	building.mesh = mesh
	building.position = pos + Vector3(0, height / 2.0, 0)
	var mat := StandardMaterial3D.new()
	mat.albedo_color = [Color("#c78b62"), Color("#d6c09a"), Color("#8d9e9a"), Color("#b66f54")][randi() % 4]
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
	var tuk := Node3D.new()
	tuk.position = pos
	add_child(tuk)
	var body := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(1.5, 1.0, 2.2)
	body.mesh = mesh
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color("#e4b72f")
	body.material_override = mat
	tuk.add_child(body)
	for x in [-0.55, 0.55]:
		for z in [-0.7, 0.7]:
			var wheel := MeshInstance3D.new()
			var cylinder := CylinderMesh.new()
			cylinder.top_radius = 0.25
			cylinder.bottom_radius = 0.25
			cylinder.height = 0.18
			wheel.mesh = cylinder
			wheel.position = Vector3(x, -0.35, z)
			wheel.rotation_degrees.z = 90
			var rubber := StandardMaterial3D.new()
			rubber.albedo_color = Color("#17191b")
			wheel.material_override = rubber
			tuk.add_child(wheel)

func _create_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var label := Label.new()
	label.text = "NAYA MUMBAI  •  " + GameData.game_mode.to_upper() + "\nWASD Move  |  Shift Sprint  |  Space Jump  |  Esc Release Mouse"
	label.position = Vector2(18, 18)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_font_size_override("font_size", 16)
	layer.add_child(label)
	var save_button := Button.new()
	save_button.text = "SAVE"
	save_button.position = Vector2(18, 78)
	save_button.pressed.connect(func(): GameData.save_game())
	layer.add_child(save_button)
