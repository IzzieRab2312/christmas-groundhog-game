extends Node


@onready var win_screen: ColorRect = $"../Overlay/WinScreen"
@onready var stats_label: Label = $"../Overlay/WinScreen/PanelContainer/MarginContainer/VBoxContainer/StatsLabel"
@onready var restart_button: Button = $"../Overlay/WinScreen/PanelContainer/MarginContainer/VBoxContainer/RestartButton"
@onready var main_menu_button: Button = $"../Overlay/WinScreen/PanelContainer/MarginContainer/VBoxContainer/MainMenuButton"
@onready var quit_button: Button = $"../Overlay/WinScreen/PanelContainer/MarginContainer/VBoxContainer/QuitButton"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	win_screen.process_mode = Node.PROCESS_MODE_ALWAYS
	SignalHub.winGame.connect(_on_win)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	main_menu_button.pressed.connect(_on_mainmenu_pressed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_win():
	win_screen.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
	GlobalVars.finished_successfully=0

func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit_pressed():
	get_tree().quit()

func _on_mainmenu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/UI Elements/main_menu.tscn")
