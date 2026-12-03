extends Control

func _ready() -> void:
	_build_menu()

func _build_menu() -> void:
	var bg := ColorRect.new()
	bg.color = Color("#101b24")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var panel := VBoxContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-190, -210)
	panel.size = Vector2(380, 420)
	panel.add_theme_constant_override("separation", 16)
	add_child(panel)
	var title := Label.new()
	title.text = "INDIAN GANGSTER\nSIMULATOR"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 34)
	panel.add_child(title)
	var subtitle := Label.new()
	subtitle.text = "A CITY OF STORIES"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_color_override("font_color", Color("#e6b85c"))
	panel.add_child(subtitle)
	_add_button(panel, "STORY MODE", _start_story)
	_add_button(panel, "SANDBOX MODE", _start_sandbox)
	_add_button(panel, "MULTIPLAYER", _open_multiplayer)
	_add_button(panel, "QUIT", func(): get_tree().quit())

func _add_button(parent: VBoxContainer, caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(300, 48)
	button.pressed.connect(action)
	parent.add_child(button)

func _start_story() -> void:
	GameData.game_mode = "story"
	get_tree().change_scene_to_file("res://scenes/world.tscn")

func _start_sandbox() -> void:
	GameData.game_mode = "sandbox"
	get_tree().change_scene_to_file("res://scenes/world.tscn")

func _open_multiplayer() -> void:
	get_tree().change_scene_to_file("res://scenes/multiplayer.tscn")
