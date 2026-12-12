extends CharacterBody2D

class_name golfer

@export var health = 100
@export var speed = 100
@onready var blood: CPUParticles2D = $Blood

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var _is_dead = false
var _target = null
var _is_shrinking = false


func _ready() -> void:
	match Global.difficulty:
		"easy":
			easy()
		"medium":
			medium()
		"hard":
			hard()

func easy() -> void:
	speed = 90

func medium() -> void:
	speed = 120
	
func hard() -> void:
	speed = 150



func _process(delta: float) -> void:
	if _is_shrinking:
		scale = scale.move_toward(Vector2.ZERO, 5 * delta)

	if scale == Vector2.ZERO:
		queue_free()
		
	
func _physics_process(delta: float) -> void:
	if _target:
		RUN_AWAY_AHHHH(delta)

func _on_sight_area_entered(area: Area2D) -> void:
	if area is Lawn_Mower:
		_target = area
		$AnimatedSprite2D.play("RUN")
func _on_sight_area_exited(area: Area2D) -> void:
	if area is Lawn_Mower:
		_target = null
		$AnimatedSprite2D.play("default")

func RUN_AWAY_AHHHH(delta: float) -> void:
	var _direction = (_target.position - position).normalized()
	var away_direction = (global_position- _target.global_position)
	
	position += -_direction * speed * delta
	look_at(global_position - away_direction)

	
	
func take_damage(_damage) ->void:
	if _is_dead:
		return
	health -= _damage
	if health <= 0:
		die()

func die() -> void:
	_is_dead = true
	_target = null
	$Blood.emitting = true
	_is_shrinking = true
	Global.kills += 1
	
	var hud = get_tree().get_first_node_in_group("hud")
	if hud:
		hud.refuel()
