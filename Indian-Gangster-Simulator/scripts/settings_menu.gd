extends Control

var waiting_action := ""
var binding_buttons: Dictionary = {}
var status_label: Label

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_build_settings()

func _build_settings() -> void:
	var bg := ColorRect.new()
	bg.color = Color("#0b1119")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-385, -330)
	panel.size = Vector2(770, 660)
	add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 10)
	panel.add_child(column)

	var title := Label.new()
	title.text = "SETTINGS  /  CONTROLS"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color("#e6b85c"))
	column.add_child(title)

	var note := Label.new()
	note.text = "Select CHANGE, then press a keyboard key or mouse button."
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.add_theme_color_override("font_color", Color("#bcc7d2"))
	column.add_child(note)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(700, 310)
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_child(scroll)

	var rows := VBoxContainer.new()
	rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rows.add_theme_constant_override("separation", 5)
	scroll.add_child(rows)

	for action in GameData.ACTION_LABELS.keys():
		var row := HBoxContainer.new()
		row.custom_minimum_size.y = 38
		rows.add_child(row)

		var action_label := Label.new()
		action_label.text = GameData.ACTION_LABELS[action]
		action_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		action_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		row.add_child(action_label)

		var bind_button := Button.new()
		bind_button.custom_minimum_size = Vector2(190, 36)
		bind_button.pressed.connect(_begin_rebind.bind(str(action)))
		row.add_child(bind_button)
		binding_buttons[str(action)] = bind_button

	_refresh_bindings()

	var sensitivity_row := HBoxContainer.new()
	column.add_child(sensitivity_row)
	var sensitivity_label := Label.new()
	sensitivity_label.text = "Mouse sensitivity"
	sensitivity_label.custom_minimum_size.x = 180
	sensitivity_row.add_child(sensitivity_label)
	var sensitivity_slider := HSlider.new()
	sensitivity_slider.min_value = 0.5
	sensitivity_slider.max_value = 3.0
	sensitivity_slider.step = 0.1
	sensitivity_slider.value = GameData.mouse_sensitivity / 0.0025
	sensitivity_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sensitivity_slider.value_changed.connect(_set_sensitivity)
	sensitivity_row.add_child(sensitivity_slider)

	var distance_row := HBoxContainer.new()
	column.add_child(distance_row)
	var distance_label := Label.new()
	distance_label.text = "Camera distance"
	distance_label.custom_minimum_size.x = 180
	distance_row.add_child(distance_label)
	var distance_slider := HSlider.new()
	distance_slider.min_value = 2.5
	distance_slider.max_value = 8.0
	distance_slider.step = 0.5
	distance_slider.value = GameData.camera_distance
	distance_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	distance_slider.value_changed.connect(_set_camera_distance)
	distance_row.add_child(distance_slider)

	var invert_check := CheckBox.new()
	invert_check.text = "Invert vertical mouse look"
	invert_check.button_pressed = GameData.invert_mouse_y
	invert_check.toggled.connect(_set_invert_mouse)
	column.add_child(invert_check)

	status_label = Label.new()
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.add_theme_color_override("font_color", Color("#e6b85c"))
	column.add_child(status_label)

	var buttons := HBoxContainer.new()
	buttons.alignment = BoxContainer.ALIGNMENT_CENTER
	buttons.add_theme_constant_override("separation", 16)
	column.add_child(buttons)

	var reset_button := Button.new()
	reset_button.text = "RESET KEYBINDS"
	reset_button.custom_minimum_size = Vector2(210, 44)
	reset_button.pressed.connect(_reset_bindings)
	buttons.add_child(reset_button)

	var back_button := Button.new()
	back_button.text = "BACK TO MENU"
	back_button.custom_minimum_size = Vector2(210, 44)
	back_button.pressed.connect(_back_to_menu)
	buttons.add_child(back_button)

func _refresh_bindings() -> void:
	for action in binding_buttons.keys():
		var button: Button = binding_buttons[action]
		button.text = GameData.binding_text(action) + "   •   CHANGE"

func _begin_rebind(action: String) -> void:
	waiting_action = action
	var button: Button = binding_buttons[action]
	button.text = "PRESS A KEY..."
	status_label.text = "Waiting for: " + GameData.ACTION_LABELS[action]

func _input(event: InputEvent) -> void:
	if waiting_action.is_empty():
		return
	var captured_event: InputEvent
	if event is InputEventKey and event.pressed and not event.echo:
		captured_event = event
	elif event is InputEventMouseButton and event.pressed:
		captured_event = event
	else:
		return

	var action := waiting_action
	waiting_action = ""
	if GameData.set_binding(action, captured_event):
		status_label.text = "Saved: " + GameData.ACTION_LABELS[action]
	else:
		status_label.text = "That input is already assigned, or cannot be used."
	_refresh_bindings()
	get_viewport().set_input_as_handled()

func _set_sensitivity(value: float) -> void:
	GameData.mouse_sensitivity = value * 0.0025
	GameData.save_settings()

func _set_camera_distance(value: float) -> void:
	GameData.camera_distance = value
	GameData.save_settings()

func _set_invert_mouse(enabled: bool) -> void:
	GameData.invert_mouse_y = enabled
	GameData.save_settings()

func _reset_bindings() -> void:
	waiting_action = ""
	GameData.reset_bindings()
	status_label.text = "Default controls restored."
	_refresh_bindings()

func _back_to_menu() -> void:
	waiting_action = ""
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
