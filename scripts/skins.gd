extends Control

@onready var start: Button = $Start
@onready var easy_3: Button = $Easy3
@onready var easy_2: Button = $Easy2
@onready var easy: Button = $Easy



func _ready() -> void:
	$Easy3.hide()
	easy.pressed.connect(_on_car1_pressed)
	easy_2.pressed.connect(_on_car2_pressed)
	start.pressed.connect(_on_MM_pressed)
	easy_3.pressed.connect(_on_car3_pressed)

func _process(_delta: float) -> void:
	if Global.high_score >= 50:
		$Panel.hide()
		$Easy3.show()


func _on_car1_pressed() -> void:
	Global.skin = "1"

func _on_car2_pressed() -> void:
	Global.skin = "2"

func _on_car3_pressed() -> void:
	
	Global.skin = "3"
func _on_MM_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
