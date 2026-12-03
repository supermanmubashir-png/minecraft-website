extends Control

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = Color("#101b24")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var title := Label.new()
	title.text = "INDIAN\nGANGSTER SIMULATOR"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 42)
	title.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(title)
	var timer := get_tree().create_timer(2.0)
	await timer.timeout
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
