extends Control

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_build_menu()

func _build_menu() -> void:
	var bg := ColorRect.new()
	bg.color = Color("#0b1119")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)

	var glow := ColorRect.new()
	glow.color = Color("#172638")
	glow.position = Vector2(0, 0)
	glow.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(glow)
	move_child(glow, 0)

	var panel := VBoxContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-230, -285)
	panel.size = Vector2(460, 570)
	panel.add_theme_constant_override("separation", 13)
	add_child(panel)

	var eyebrow := Label.new()
	eyebrow.text = "A JACK STORY"
	eyebrow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	eyebrow.add_theme_color_override("font_color", Color("#c8a15a"))
	eyebrow.add_theme_font_size_override("font_size", 16)
	panel.add_child(eyebrow)

	var title := Label.new()
	title.text = "INDIAN UNDERWORLD"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 34)
	title.add_theme_color_override("font_color", Color("#fff1d0"))
	panel.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "RISE OF A DON"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 26)
	subtitle.add_theme_color_override("font_color", Color("#e6b85c"))
	panel.add_child(subtitle)

	var tagline := Label.new()
	tagline.text = "NAYA MUMBAI IS YOURS TO EXPLORE"
	tagline.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tagline.add_theme_color_override("font_color", Color("#b9c5d0"))
	panel.add_child(tagline)

	var spacer := Control.new()
	spacer.custom_minimum_size.y = 12
	panel.add_child(spacer)

	_add_button(panel, "STORY MODE", _start_story)
	_add_button(panel, "SANDBOX MODE", _start_sandbox)
	_add_button(panel, "MULTIPLAYER", _open_multiplayer)
	_add_button(panel, "SETTINGS  •  CONTROLS", _open_settings)
	_add_button(panel, "QUIT", func(): get_tree().quit())

func _add_button(parent: VBoxContainer, caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(420, 50)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 17)
	button.pressed.connect(action)
	parent.add_child(button)

func _start_story() -> void:
	GameData.game_mode = "story"
	_launch_world()

func _start_sandbox() -> void:
	GameData.game_mode = "sandbox"
	_launch_world()

func _launch_world() -> void:
	var error := get_tree().change_scene_to_file("res://scenes/world.tscn")
	if error != OK:
		var dialog := AcceptDialog.new()
		dialog.title = "Unable to start game"
		dialog.dialog_text = "Godot could not load the open world. Error code: " + str(error) + "\nCheck the Output and Debugger panels for the original error."
		add_child(dialog)
		dialog.popup_centered()

func _open_multiplayer() -> void:
	get_tree().change_scene_to_file("res://scenes/multiplayer.tscn")

func _open_settings() -> void:
	get_tree().change_scene_to_file("res://scenes/settings.tscn")
