extends Control

@onready var main_menu: Button = $Quit
@onready var quit_2: Button = $Quit2

func _ready() -> void:
	# Ensures this menu and its buttons still work while the game is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()
	$Label.hide()
	$ColorRect.hide()
	$Quit.hide()
	$Quit2.hide()
	
	main_menu.pressed.connect(_on_main_menu_pressed)
	quit_2.pressed.connect(_on_quit_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): # Escape key
		get_viewport().set_input_as_handled()
		toggle_pause()

func toggle_pause() -> void:
	$ColorRect.show()
	$Label.show()
	$Quit.show()
	$Quit2.show()
	var new_pause_state = !get_tree().paused
	get_tree().paused = new_pause_state
	visible = new_pause_state

func _on_main_menu_pressed() -> void:
	get_tree().paused = false # Unpause first so the main menu isn't frozen!
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn") # Check your exact path

func _on_quit_pressed() -> void:
	get_tree().quit()
