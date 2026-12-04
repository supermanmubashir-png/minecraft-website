extends Node

const SAVE_PATH := "user://savegame.json"
const SETTINGS_PATH := "user://settings.json"

const DEFAULT_BINDINGS := {
	"move_forward": KEY_W,
	"move_back": KEY_S,
	"move_left": KEY_A,
	"move_right": KEY_D,
	"sprint": KEY_SHIFT,
	"jump": KEY_SPACE,
	"interact": KEY_E,
	"vehicle_brake": KEY_X,
	"pause": KEY_ESCAPE
}

const ACTION_LABELS := {
	"move_forward": "Move forward",
	"move_back": "Move backward",
	"move_left": "Move left",
	"move_right": "Move right",
	"sprint": "Sprint",
	"jump": "Jump",
	"interact": "Interact / enter vehicle",
	"vehicle_brake": "Vehicle brake",
	"pause": "Release mouse / pause key"
}

var game_mode := "sandbox"
var completed_missions: Array[String] = []
var current_mission := ""
var player_cash := 500
var city_name := "Naya Mumbai"
var player_name := "Jack"

var mouse_sensitivity := 0.0025
var invert_mouse_y := false
var camera_distance := 4.0
var bindings: Dictionary = {}

func _ready() -> void:
	_install_default_bindings()
	_load_settings()

func _install_default_bindings() -> void:
	for action in DEFAULT_BINDINGS.keys():
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		var event := InputEventKey.new()
		event.physical_keycode = int(DEFAULT_BINDINGS[action])
		_apply_event(action, event)
		bindings[action] = {"type": "key", "code": int(DEFAULT_BINDINGS[action])}

func _apply_event(action: String, event: InputEvent) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	InputMap.action_erase_events(action)
	InputMap.action_add_event(action, event)

func _load_settings() -> void:
	if not FileAccess.file_exists(SETTINGS_PATH):
		return
	var file := FileAccess.open(SETTINGS_PATH, FileAccess.READ)
	if file == null:
		return
	var parsed = JSON.parse_string(file.get_as_text())
	if not parsed is Dictionary:
		return
	mouse_sensitivity = clampf(float(parsed.get("mouse_sensitivity", 0.0025)), 0.00125, 0.0075)
	invert_mouse_y = bool(parsed.get("invert_mouse_y", false))
	camera_distance = clampf(float(parsed.get("camera_distance", 4.0)), 2.5, 8.0)
	var saved_bindings = parsed.get("bindings", {})
	if saved_bindings is Dictionary:
		for action in saved_bindings.keys():
			if not DEFAULT_BINDINGS.has(action) or not saved_bindings[action] is Dictionary:
				continue
			var data: Dictionary = saved_bindings[action]
			var event := _event_from_data(data)
			if event != null:
				_apply_event(str(action), event)
				bindings[str(action)] = data.duplicate(true)

func _event_from_data(data: Dictionary) -> InputEvent:
	var code := int(data.get("code", 0))
	if str(data.get("type", "key")) == "mouse":
		var mouse_event := InputEventMouseButton.new()
		mouse_event.set("button_index", code)
		return mouse_event
	var key_event := InputEventKey.new()
	key_event.physical_keycode = code
	return key_event

func _event_to_data(event: InputEvent) -> Dictionary:
	if event is InputEventMouseButton:
		return {"type": "mouse", "code": int(event.button_index)}
	if event is InputEventKey:
		var code := int(event.physical_keycode)
		if code == 0:
			code = int(event.keycode)
		return {"type": "key", "code": code}
	return {}

func set_binding(action: String, event: InputEvent) -> bool:
	if not DEFAULT_BINDINGS.has(action):
		return false
	var new_data := _event_to_data(event)
	if new_data.is_empty() or int(new_data.get("code", 0)) == 0:
		return false
	for other_action in ACTION_LABELS.keys():
		if other_action == action:
			continue
		var current: Dictionary = bindings.get(other_action, {})
		if current.get("type", "") == new_data.get("type", "") and int(current.get("code", -1)) == int(new_data.get("code", -2)):
			return false
	bindings[action] = new_data
	var mapped_event := _event_from_data(new_data)
	_apply_event(action, mapped_event)
	save_settings()
	return true

func binding_text(action: String) -> String:
	var data: Dictionary = bindings.get(action, {})
	if data.is_empty():
		return "UNBOUND"
	var code := int(data.get("code", 0))
	if str(data.get("type", "key")) == "mouse":
		return "MOUSE " + str(code)
	var key_name := OS.get_keycode_string(code)
	return key_name.to_upper() if not key_name.is_empty() else "KEY " + str(code)

func reset_bindings() -> void:
	_install_default_bindings()
	save_settings()

func save_settings() -> void:
	var data := {
		"mouse_sensitivity": mouse_sensitivity,
		"invert_mouse_y": invert_mouse_y,
		"camera_distance": camera_distance,
		"bindings": bindings
	}
	var file := FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data, "\t"))

func save_game() -> void:
	var data := {
		"game_mode": game_mode,
		"completed_missions": completed_missions,
		"player_cash": player_cash,
		"city_name": city_name,
		"player_name": player_name
	}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data, "\t"))

func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) == TYPE_DICTIONARY:
		game_mode = str(parsed.get("game_mode", "sandbox"))
		completed_missions.clear()
		var saved_missions = parsed.get("completed_missions", [])
		if saved_missions is Array:
			for mission_id in saved_missions:
				completed_missions.append(str(mission_id))
		player_cash = int(parsed.get("player_cash", 500))
		city_name = str(parsed.get("city_name", "Naya Mumbai"))
		player_name = str(parsed.get("player_name", "Jack"))
