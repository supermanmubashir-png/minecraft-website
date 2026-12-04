extends Control

const COVER_TEXTURE: Texture2D = preload("res://assets/game_cover.svg")
const GOLD := Color("#e7bd64")
const CREAM := Color("#fff3dc")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_build_menu()

func _build_menu() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var artwork := TextureRect.new()
	artwork.texture = COVER_TEXTURE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.pivot_offset = Vector2(640.0, 360.0)
	artwork.scale = Vector2(1.08, 1.08)
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(artwork)

	var shade := ColorRect.new()
	shade.color = Color(0.015, 0.025, 0.045, 0.60)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)

	var left_vignette := ColorRect.new()
	left_vignette.color = Color(0.015, 0.025, 0.04, 0.45)
	left_vignette.anchor_right = 0.52
	left_vignette.anchor_bottom = 1.0
	left_vignette.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(left_vignette)

	var top_brand := Label.new()
	top_brand.text = "MIRCODESTUDIO  /  ORIGINAL GAME"
	top_brand.position = Vector2(32, 22)
	top_brand.size = Vector2(470, 28)
	top_brand.add_theme_font_size_override("font_size", 13)
	top_brand.add_theme_color_override("font_color", Color("#f0d8a8"))
	top_brand.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(top_brand)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	panel.position = Vector2(58, -285)
	panel.size = Vector2(445, 570)
	panel.mouse_filter = Control.MOUSE_FILTER_PASS

	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.045, 0.065, 0.91)
	panel_style.border_color = Color(0.78, 0.58, 0.28, 0.88)
	panel_style.border_width_left = 1
	panel_style.border_width_right = 1
	panel_style.border_width_top = 1
	panel_style.border_width_bottom = 1
	panel_style.corner_radius_top_left = 13
	panel_style.corner_radius_top_right = 13
	panel_style.corner_radius_bottom_left = 13
	panel_style.corner_radius_bottom_right = 13
	panel_style.content_margin_left = 28.0
	panel_style.content_margin_right = 28.0
	panel_style.content_margin_top = 24.0
	panel_style.content_margin_bottom = 24.0
	panel.add_theme_stylebox_override("panel", panel_style)
	add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 11)
	panel.add_child(column)

	var eyebrow := Label.new()
	eyebrow.text = "THE CITY IS WAITING"
	eyebrow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	eyebrow.add_theme_font_size_override("font_size", 13)
	eyebrow.add_theme_color_override("font_color", GOLD)
	column.add_child(eyebrow)

	var title := Label.new()
	title.text = "INDIAN\nUNDERWORLD"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 32)
	title.add_theme_color_override("font_color", CREAM)
	column.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "RISE OF A DON"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 23)
	subtitle.add_theme_color_override("font_color", GOLD)
	column.add_child(subtitle)

	var story_line := Label.new()
	story_line.text = "A JACK STORY  •  NAYA MUMBAI"
	story_line.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	story_line.add_theme_font_size_override("font_size", 12)
	story_line.add_theme_color_override("font_color", Color("#c3cbd0"))
	column.add_child(story_line)

	var separator := ColorRect.new()
	separator.color = Color(0.78, 0.58, 0.28, 0.72)
	separator.custom_minimum_size = Vector2(0, 1)
	column.add_child(separator)

	_add_button(column, "STORY MODE", _start_story, true)
	_add_button(column, "SANDBOX MODE", _start_sandbox)
	_add_button(column, "MULTIPLAYER", _open_multiplayer)
	_add_button(column, "SETTINGS  /  CONTROLS", _open_settings)
	_add_button(column, "QUIT GAME", func(): get_tree().quit())

	var right_text := Label.new()
	right_text.text = "NAYA MUMBAI\n\nONE CITY.\nONE NAME.\n\nYOUR STORY STARTS HERE."
	right_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	right_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	right_text.add_theme_font_size_override("font_size", 25)
	right_text.add_theme_color_override("font_color", CREAM)
	right_text.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	right_text.position = Vector2(-390, -130)
	right_text.size = Vector2(350, 260)
	right_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(right_text)

	var footer := Label.new()
	footer.text = "WASD TO MOVE  •  MOUSE TO LOOK  •  ESC TO RELEASE CURSOR"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	footer.offset_top = -36
	footer.offset_bottom = -12
	footer.add_theme_font_size_override("font_size", 11)
	footer.add_theme_color_override("font_color", Color("#e6dfd2"))
	footer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(footer)

	var drift := create_tween().set_loops()
	drift.tween_property(artwork, "scale", Vector2(1.12, 1.12), 12.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	drift.tween_property(artwork, "scale", Vector2(1.08, 1.08), 12.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	panel.modulate.a = 0.0
	panel.position.x = 42.0
	var entrance := create_tween()
	entrance.set_parallel(true)
	entrance.tween_property(panel, "modulate:a", 1.0, 0.75).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	entrance.tween_property(panel, "position:x", 58.0, 0.75).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func _add_button(parent: VBoxContainer, caption: String, action: Callable, featured: bool = false) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(0, 48)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", CREAM)
	button.add_theme_color_override("font_hover_color", Color("#1b2025"))
	button.add_theme_color_override("font_pressed_color", CREAM)
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.focus_mode = Control.FOCUS_ALL

	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.09, 0.13, 0.17, 0.92)
	normal.border_color = Color(0.45, 0.48, 0.48, 0.62)
	normal.border_width_left = 1
	normal.border_width_right = 1
	normal.border_width_top = 1
	normal.border_width_bottom = 1
	normal.corner_radius_top_left = 7
	normal.corner_radius_top_right = 7
	normal.corner_radius_bottom_left = 7
	normal.corner_radius_bottom_right = 7
	normal.content_margin_left = 14.0
	normal.content_margin_right = 14.0
	if featured:
		normal.bg_color = Color(0.48, 0.32, 0.12, 0.96)
		normal.border_color = GOLD

	var hover: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#d5ad63") if featured else Color("#c6a05b")
	hover.border_color = Color("#f7dfab")

	var pressed: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#755329")

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_stylebox_override("focus", hover)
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
