extends Node2D


var golfer_scene := preload("res://scenes/golfer.tscn")
var spawn_point:= []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in get_children():
		if i is Marker2D:
			spawn_point.append(i)


func _on_timer_timeout() -> void:
	var random_x = randf_range(34, 1120)
	var random_y = randf_range(26, 630)
	
	
	var _spawn = spawn_point[randi() % spawn_point.size()]

	var golfers = golfer_scene.instantiate()
	golfers.position = Vector2(random_x, random_y)
	$".".add_child(golfers)
	
	if spawn_point.is_empty(): return
