extends Control

var fuel = 100
var is_empty:bool = false
var fuel_burning = 10


@onready var Mower = get_tree().get_first_node_in_group("mower")
@onready var golfers = get_tree().get_first_node_in_group("golfer")
@onready var start: Button = $Start
@onready var quit: Button = $Quit
@onready var kills_amount: Label = $"kills amount"

var golfer_blood_pressure = 0

func _ready() -> void:
	#yay
	
	$Label.hide()
	$Start.hide()
	$Quit.hide()
	$ColorRect.hide()
	start.pressed.connect(_on_start_pressed)
	quit.pressed.connect(_on_quit_pressed)
	
	match Global.difficulty:
		"easy":
			easy()
		"medium":
			medium()
		"hard":
			hard()

func easy() -> void:
	golfer_blood_pressure = 40
	fuel_burning = 10
func medium() -> void:
	golfer_blood_pressure = 35
	fuel_burning = 10
func hard() -> void:
	golfer_blood_pressure = 30
	fuel_burning = 11
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if fuel >= 100:
		fuel = 100
	kills_amount.text = str(Global.kills)

	
	if is_empty:
		return
	if fuel > 0:
		fuel -= fuel_burning * delta
	$ProgressBar.value = fuel
	if fuel <= 0:
		Mower.out_of_fuel()
		$Label.show()
		$Start.show()
		$Quit.show()
		$ColorRect.show()
	
func refuel() ->void:
		fuel += golfer_blood_pressure
