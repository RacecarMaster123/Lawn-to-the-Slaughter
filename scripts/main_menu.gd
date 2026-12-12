extends Control


@onready var start: Button = $Start
@onready var quit: Button = $Quit
@onready var options: Button = $Options

func _ready() -> void:
	start.pressed.connect(_on_start_pressed)
	quit.pressed.connect(_on_quit_pressed)
	options.pressed.connect(_on_skins_pressed)
	if Global.kills >= Global.high_score:
		Global.high_score = Global.kills
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/difficulty.tscn")
	Global.kills = 0
func _on_quit_pressed() -> void:
	get_tree().quit()
	
func _on_skins_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/skins.tscn")
