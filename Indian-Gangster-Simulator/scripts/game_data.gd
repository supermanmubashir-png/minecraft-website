extends Node

var game_mode := "sandbox"
var completed_missions: Array[String] = []
var current_mission := ""
var player_cash := 500
var city_name := "Naya Mumbai"

const SAVE_PATH := "user://savegame.json"

func save_game() -> void:
	var data := {
		"game_mode": game_mode,
		"completed_missions": completed_missions,
		"player_cash": player_cash,
		"city_name": city_name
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
		completed_missions = parsed.get("completed_missions", [])
		player_cash = int(parsed.get("player_cash", 500))
		city_name = str(parsed.get("city_name", "Naya Mumbai"))
