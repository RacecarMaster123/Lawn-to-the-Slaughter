extends Control

@onready var easy: Button = $HBoxContainer/Easy
@onready var medium: Button = $HBoxContainer/Medium
@onready var hard: Button = $HBoxContainer/Hard


func _ready() -> void:
	easy.pressed.connect(difficult_easy)
	medium.pressed.connect(difficulty_medium)
	hard.pressed.connect(difficulty_hard)

func difficult_easy() -> void:
	Global.difficulty = "easy"
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")

func difficulty_medium() -> void:
	Global.difficulty = "medium"
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")

func difficulty_hard() -> void:
	Global.difficulty = "hard"
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")
