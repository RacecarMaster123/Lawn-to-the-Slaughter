extends Node

class_name Border

@onready var lawn_border: Path2D = $"lawn border"

var _lawn_path: Curve2D


func _ready() -> void:
	_lawn_path = lawn_border.curve

func _process(_delta: float) -> void:
	pass
func get_direction_border(from_pos: Vector2) -> Vector2:
	var closest_offset: float = _lawn_path.get_closest_offset(from_pos)
	var nearest_point: Vector2 = _lawn_path.sample_baked(closest_offset)
	return from_pos.direction_to(nearest_point)

func _on_border_area_entered(area: Area2D) -> void:
	if area is Lawn_Mower:
		area.hit_boundry(get_direction_border(area.position))
