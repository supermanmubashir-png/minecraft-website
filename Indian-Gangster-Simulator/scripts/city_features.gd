extends Node3D
## Lightweight city-life layer: pedestrian crowds, moving traffic, campaign objective and touch HUD.
var world: Node3D
var player: Node3D
var cars: Array[Node3D] = []
var walkers: Array[Node3D] = []
var campaign: Array = []
var chapter := 0
var target: Vector3 = Vector3(12, 0, 12)
var marker: MeshInstance3D
var objective_label: Label
var dialogue_label: Label
var inside := false
var touch_layer: CanvasLayer

func _ready() -> void:
	world = get_parent()
	player = world.get_node_or_null("Player")
	_load_campaign()
	_spawn_pedestrians()
	_spawn_traffic()
	_create_campaign_hud()
	_create_interior_entrance()
	_create_touch_controls()
	_set_chapter()

func _process(delta: float) -> void:
	for car in cars:
		car.position += car.transform.basis.z * delta * float(car.get_meta("speed"))
		if abs(car.position.x) > 92 or abs(car.position.z) > 92:
			car.position = Vector3(-88 if car.position.x > 0 else 88, 0.55, car.position.z)
	for npc in walkers:
		var destination: Vector3 = npc.get_meta("destination")
		var direction := destination - npc.position
		if direction.length() < 1.2:
			destination = Vector3(randf_range(-75,75), 0, randf_range(-75,75))
			npc.set_meta("destination", destination)
		else:
			npc.position += direction.normalized() * delta * 1.15
			npc.look_at(Vector3(destination.x, npc.position.y, destination.z))
	if player and not inside and player.global_position.distance_to(target) < 4.0:
		_complete_chapter()

func _load_campaign() -> void:
	var file := FileAccess.open("res://data/story_campaign.json", FileAccess.READ)
	if file:
		var parsed = JSON.parse_string(file.get_as_text())
		if parsed is Dictionary:
			campaign = parsed.get("chapters", [])

func _spawn_pedestrians() -> void:
	for i in range(14):
		var npc := CharacterBody3D.new()
		var mesh := MeshInstance3D.new()
		var capsule := CapsuleMesh.new()
		capsule.radius = 0.34
		capsule.height = 1.65
		mesh.mesh = capsule
		var mat := StandardMaterial3D.new()
		var palette := [Color("#bd7956"), Color("#d5b08a"), Color("#536b7d"), Color("#8b5b48"), Color("#4f7660")]
		mat.albedo_color = palette[i % palette.size()]
		mesh.material_override = mat
		mesh.position.y = 0.85
		npc.add_child(mesh)
		npc.position = Vector3(randf_range(-72,72), 0, randf_range(-72,72))
		npc.set_meta("destination", Vector3(randf_range(-72,72),0,randf_range(-72,72)))
		world.add_child(npc)
		walkers.append(npc)

func _spawn_traffic() -> void:
	for i in range(7):
		var car := Node3D.new()
		var body := MeshInstance3D.new()
		var box := BoxMesh.new()
		box.size = Vector3(1.8,0.8,3.5)
		body.mesh = box
		var paint := StandardMaterial3D.new()
		paint.albedo_color = [Color("#c94f3d"),Color("#e2e0d6"),Color("#426c8c"),Color("#d5aa37")][i%4]
		body.material_override = paint
		body.position.y = 0.75
		car.add_child(body)
		var cabin := MeshInstance3D.new()
		var cabin_mesh := BoxMesh.new()
		cabin_mesh.size = Vector3(1.45,0.65,1.55)
		cabin.mesh = cabin_mesh
		cabin.position = Vector3(0,1.35,-0.15)
		car.add_child(cabin)
		car.position = Vector3(-78 + i * 23,0.55,4 if i%2==0 else -4)
		car.set_meta("speed", 4.0 + float(i%3))
		world.add_child(car)
		cars.append(car)

func _create_campaign_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	objective_label = Label.new()
	objective_label.position = Vector2(18,205)
	objective_label.add_theme_color_override("font_color", Color("#ffe2a0"))
	objective_label.add_theme_font_size_override("font_size", 17)
	layer.add_child(objective_label)
	dialogue_label = Label.new()
	dialogue_label.position = Vector2(18,255)
	dialogue_label.size = Vector2(600,65)
	dialogue_label.add_theme_color_override("font_color", Color.WHITE)
	layer.add_child(dialogue_label)
	marker = MeshInstance3D.new()
	var ring := CylinderMesh.new()
	ring.top_radius = 1.8
	ring.bottom_radius = 1.8
	ring.height = 0.16
	marker.mesh = ring
	var gold := StandardMaterial3D.new()
	gold.albedo_color = Color("#ffd36b")
	gold.emission_enabled = true
	gold.emission = Color("#a87922")
	marker.material_override = gold
	world.add_child(marker)

func _set_chapter() -> void:
	if campaign.is_empty(): return
	var item: Dictionary = campaign[chapter % campaign.size()]
	target = Vector3(item.target[0],item.target[1],item.target[2])
	marker.position = target + Vector3.UP * 0.15
	objective_label.text = "STORY  •  CHAPTER %02d/%02d\n%s — %s" % [chapter+1,campaign.size(),item.title,item.objective]
	dialogue_label.text = item.dialogue

func _complete_chapter() -> void:
	var item: Dictionary = campaign[chapter % campaign.size()]
	GameData.player_cash += int(item.reward)
	GameData.completed_missions.append(str(item.id))
	GameData.save_game()
	dialogue_label.text = "Chapter complete  •  +₹%d" % int(item.reward)
	chapter += 1
	if chapter < campaign.size():
		_set_chapter()
	else:
		objective_label.text = "CAMPAIGN COMPLETE  •  NAYA MUMBAI"
		marker.visible = false

func _create_interior_entrance() -> void:
	var sign := Label3D.new()
	sign.text = "COMMUNITY HOUSE  •  E TO ENTER"
	sign.position = Vector3(12,3,12)
	world.add_child(sign)

func _create_touch_controls() -> void:
	if not OS.has_feature("mobile"): return
	touch_layer = CanvasLayer.new()
	add_child(touch_layer)
	var pad := Control.new()
	pad.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	touch_layer.add_child(pad)
	var actions := ["move_left","move_right","move_forward","move_back","jump","interact"]
	var labels := ["◀","▶","▲","▼","JUMP","USE"]
	var positions := [Vector2(28,-150),Vector2(128,-150),Vector2(78,-205),Vector2(78,-95),Vector2(-145,-105),Vector2(-145,-185)]
	for i in range(actions.size()):
		var button := TouchScreenButton.new()
		var shape := CircleShape2D.new()
		shape.radius = 34
		button.shape = shape
		button.position = Vector2(110,0) + positions[i]
		button.action = actions[i]
		pad.add_child(button)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and player and player.global_position.distance_to(Vector3(12,0,12)) < 4.0:
		_toggle_interior()

func _toggle_interior() -> void:
	inside = not inside
	if inside:
		player.global_position = Vector3(12,0,12)
		dialogue_label.text = "Community House: a quiet place to meet the people of Naya Mumbai."
	else:
		player.global_position = Vector3(16,0,12)
		dialogue_label.text = "You stepped back out onto the street."
