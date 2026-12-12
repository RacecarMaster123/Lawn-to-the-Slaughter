extends Node

@onready var color_rect: ColorRect = $ColorRect
@onready var bob: Sprite2D = $Bob
@onready var mower: Sprite2D = $Sprite2D
@onready var camera: Camera2D = $Camera2D

func _ready() -> void:
	DialogueManager.show_dialogue_balloon(load("res://scripts/Main.dialogue"), "start")
	$Sprite2D2.hide()
	skin()

func skin() -> void:
	if Global.skin == "2":
		$Sprite2D.region_rect = Rect2(3, 36, 60, 24)
	
	elif Global.skin == "1":
		$Sprite2D.region_rect = Rect2(3, 4, 60, 24)
	else:
		$Sprite2D.region_rect = Rect2(3, 132, 60, 24)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
func fade_out() -> void:
	var tween := create_tween()
	tween.tween_property(color_rect, "color:a", 0.0, 0.5)

func walk_off() -> void:
	var tween := create_tween()
	$Bob.rotation = 0
	tween.tween_property(bob, "position", Vector2(495, 564), 1.0)
	await tween.finished
	$Bob.hide()
		

func countdown_to_10() -> void:
	#1
	$"Main Character".position.y +=20
	$Sprite2D2.show()
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(175, 104, 47, 94)
	await $"Main Character".animation_finished
	#2
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(235.0, 111.0, 63.0, 78.0)
	await $"Main Character".animation_finished
	#3
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(310.0, 111.0, 49.0, 82.0)
	await $"Main Character".animation_finished
	#4
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(374.0, 109.0, 54.0, 85.0)
	await $"Main Character".animation_finished
	#5
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(447.0, 111.0, 56.0, 85.0)
	await $"Main Character".animation_finished
	#6
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(518.0, 109.0, 57.0, 90.0)
	await $"Main Character".animation_finished
	#77
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(193.0, 15.0, 67.0, 80.0)
	await $"Main Character".animation_finished
	#8
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(276.0, 1.0, 67.0, 100.0)
	await $"Main Character".animation_finished
	#9
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(358.0, 4.0, 67.0, 96.0)
	await $"Main Character".animation_finished
	#10
	$"Main Character".play("yank")
	$Sprite2D2.region_rect = Rect2(443.0, 9.0, 90.0, 88.0)
	await $"Main Character".animation_finished
func number11() -> void:
	$"Main Character".play("slow_yank")
	$Sprite2D2.region_rect = Rect2(-5.0, 7.0, 119.0, 186.0)
	await $"Main Character".animation_finished
	$"Main Character".play("idle")
	$"Main Character".position.y -= 20
func kill_MC() -> void:
	await get_tree().create_timer(2.0).timeout
	
	var tween := create_tween().set_parallel(true)
	

	tween.tween_property(mower, "position", Vector2(558, 210), 2.0)
	
	tween.tween_callback($Blood.restart).set_delay(0.7)
	tween.tween_callback($"Main Character".hide).set_delay(0.7)
	
	$Label.hide()
	tween.tween_property(camera, "zoom", Vector2(1.0, 1.0), 2.0)\
		.set_delay(2.0)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
		
	await tween.finished

func change_scenes() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
