extends Control

const COVER_TEXTURE: Texture2D = preload("res://assets/game_icon.webp")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_build_splash()

func _build_splash() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	modulate.a = 1.0

	var artwork := TextureRect.new()
	artwork.texture = COVER_TEXTURE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	artwork.pivot_offset = Vector2(640.0, 360.0)
	artwork.scale = Vector2(1.06, 1.06)
	add_child(artwork)

	var shade := ColorRect.new()
	shade.color = Color(0.015, 0.025, 0.04, 0.44)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)

	var top_line := ColorRect.new()
	top_line.color = Color("#e7bd64")
	top_line.position = Vector2(0, 0)
	top_line.size = Vector2(1280, 4)
	top_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(top_line)

	var eyebrow := Label.new()
	eyebrow.text = "A JACK STORY"
	eyebrow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	eyebrow.add_theme_font_size_override("font_size", 17)
	eyebrow.add_theme_color_override("font_color", Color("#f0d59c"))
	eyebrow.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	eyebrow.position = Vector2(-300, -92)
	eyebrow.size = Vector2(600, 34)
	eyebrow.modulate.a = 0.0
	eyebrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(eyebrow)

	var title := Label.new()
	title.text = "INDIAN UNDERWORLD"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 43)
	title.add_theme_color_override("font_color", Color("#fff4dc"))
	title.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	title.position = Vector2(-500, -55)
	title.size = Vector2(1000, 72)
	title.scale = Vector2(0.94, 0.94)
	title.modulate.a = 0.0
	title.pivot_offset = Vector2(500, 36)
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(title)

	var subtitle := Label.new()
	subtitle.text = "RISE OF A DON"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 27)
	subtitle.add_theme_color_override("font_color", Color("#e9bd63"))
	subtitle.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	subtitle.position = Vector2(-300, 22)
	subtitle.size = Vector2(600, 48)
	subtitle.modulate.a = 0.0
	subtitle.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(subtitle)

	var footer := Label.new()
	footer.text = "NAYA MUMBAI  •  ONE CITY. ONE NAME."
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 13)
	footer.add_theme_color_override("font_color", Color("#f2e6d0"))
	footer.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	footer.offset_top = -54
	footer.offset_bottom = -24
	footer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(footer)

	var intro := create_tween()
	intro.set_parallel(true)
	intro.tween_property(artwork, "scale", Vector2(1.12, 1.12), 4.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	intro.tween_property(eyebrow, "modulate:a", 1.0, 0.65).set_delay(0.25)
	intro.tween_property(title, "modulate:a", 1.0, 0.95).set_delay(0.45)
	intro.tween_property(title, "scale", Vector2.ONE, 1.0).set_delay(0.45).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	intro.tween_property(subtitle, "modulate:a", 1.0, 0.85).set_delay(1.0)

	await get_tree().create_timer(3.5).timeout
	var fade := create_tween()
	fade.tween_property(self, "modulate:a", 0.0, 0.75).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await fade.finished
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
