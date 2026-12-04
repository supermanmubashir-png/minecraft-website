extends Control

const PORT := 8910
var peer: ENetMultiplayerPeer

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var bg := ColorRect.new()
	bg.color = Color("#101b24")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	var panel := VBoxContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-180, -150)
	panel.size = Vector2(360, 300)
	panel.add_theme_constant_override("separation", 12)
	add_child(panel)
	var title := Label.new()
	title.text = "CUSTOM ROOM"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	panel.add_child(title)
	var host := Button.new()
	host.text = "HOST ROOM"
	host.pressed.connect(_host_room)
	panel.add_child(host)
	var address := LineEdit.new()
	address.placeholder_text = "Host IP address"
	address.text = "127.0.0.1"
	panel.add_child(address)
	var join := Button.new()
	join.text = "JOIN ROOM"
	join.pressed.connect(func(): _join_room(address.text))
	panel.add_child(join)
	var back := Button.new()
	back.text = "BACK"
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
	panel.add_child(back)
	var note := Label.new()
	note.text = "Prototype networking: share an IP only with people you know. Router/firewall setup may be required."
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	panel.add_child(note)

func _host_room() -> void:
	peer = ENetMultiplayerPeer.new()
	var error := peer.create_server(PORT, 8)
	if error == OK:
		multiplayer.multiplayer_peer = peer
		_show_status("Room hosted on port " + str(PORT))
	else:
		_show_status("Could not host room. Error: " + str(error))

func _join_room(ip: String) -> void:
	peer = ENetMultiplayerPeer.new()
	var error := peer.create_client(ip.strip_edges(), PORT)
	if error == OK:
		multiplayer.multiplayer_peer = peer
		_show_status("Connecting to " + ip)
	else:
		_show_status("Could not connect. Error: " + str(error))

func _show_status(message: String) -> void:
	var dialog := AcceptDialog.new()
	dialog.dialog_text = message
	add_child(dialog)
	dialog.popup_centered()
