extends Area2D


class_name Lawn_Mower

@export var max_speed: float = 0
@export var friction: float = 381.0
@export var acceleration: float = 150.0
@export var steer_strenght: float = 4.0
@export var min_steer_factor: float = 0.55
@export var bounce_time: float = 0.5
@export var bounce_force: float = 30.0
@onready var blood: CPUParticles2D = $blood
var min_speed: float = 100

var _throttle: float = 0.00000
var _velocity:float = 0.00
var _steer: float = 0.000
var _bounce_tween: Tween
var _bounce_target: Vector2 = Vector2.ZERO
var _damage: float = 100

func _ready() -> void:
	match Global.difficulty:
		"easy":
			easy()
		"medium":
			medium()
		"hard":
			hard()
	Skins()
func easy() ->void:
	max_speed = 380
	steer_strenght = 6
func medium() ->void:
	max_speed = 440
	acceleration = 200
	steer_strenght = 4.5
func hard() ->void:
	steer_strenght = 3.5
	acceleration = 300
	max_speed = 520
	min_speed = 500

func Skins() -> void:
	if Global.skin == "1":
		$Sprite2D.region_rect = Rect2(3.0, 4.0, 60.0, 24.0)
	if Global.skin == "2":
		$Sprite2D.region_rect = Rect2(3.0, 36.0, 60.0, 24.0)
	if Global.skin == "3":
		$Sprite2D.region_rect = Rect2(3.0, 132.0, 60.0, 24.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_throttle = Input.get_action_strength("ui_up")
	_steer = Input.get_axis("ui_left", "ui_right")
	


func _physics_process(delta: float) -> void:
	apply_throttle(delta)
	apply_rotation(delta)
	position += transform.x * _velocity * delta

	
func apply_throttle(delta: float) -> void:
	if _throttle > 0.0:
		_velocity += acceleration * delta
	else:
		_velocity -= friction * delta

	_velocity = clampf(_velocity, min_speed, max_speed)

func get_steer_factor() -> float:
	return clampf(
		1.0 - pow(_velocity / max_speed, 2.0),
		min_steer_factor,
		1.0
	) * steer_strenght


func apply_rotation(delta: float) -> void:
	rotate(get_steer_factor() * delta * _steer)


func bounce_done() ->void:
	set_physics_process(true)
	_bounce_tween = null

func bounce(dir_to_path) -> void:
	set_physics_process(false)
	_velocity = 0.
	_bounce_target = position + (dir_to_path * bounce_force)
	
	if _bounce_tween and _bounce_tween.is_running(): 
		_bounce_tween.kill()
	
	rotation_degrees = fmod(rotation_degrees, 360)
	_bounce_tween = create_tween()
	_bounce_tween.set_parallel()
	_bounce_tween.tween_property(self, "position", _bounce_target, bounce_time)
	_bounce_tween.tween_property(self, "rotation_degrees", rotation_degrees + 540, bounce_time)
	_bounce_tween.set_parallel(false)
	_bounce_tween.finished.connect(bounce_done)
	
	#position += -transform.x * bounce_force
	#await get_tree().create_timer(bounce_time).timeout
	#set_physics_process(true)


func hit_boundry(dir_to_path: Vector2) -> void:
	bounce(dir_to_path)


func _on_hit_box_body_entered(body: Node2D) -> void:
	if body is golfer:
		body.take_damage(_damage)
		if $blood.emitting != true:
			$blood.emitting = true

func out_of_fuel() ->void:
	acceleration = 0
	steer_strenght = 0
	min_speed = 0
