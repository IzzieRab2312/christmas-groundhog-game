extends Node

@export var minigames_array :Array[Node]

@onready var warning_sign: StaticBody2D = $"../WarningSign"
@onready var warning_start_timer: Timer = $"../WarningStartTimer"
@onready var button_panel_placeholder: ColorRect = $"../CanvasLayer/ButtonPanelPLACEHOLDER"
@onready var death_timer: Timer=$"../WarningSign/DeathTimer"
@onready var win_screen: ColorRect = $"../Overlay/WinScreen"

@onready var minigame1_button : Button = $"../CanvasLayer/ButtonPanelPLACEHOLDER/PanelContainer/MarginContainer/VBoxContainer/Minigame1"
@onready var minigame2_button : Button = $"../CanvasLayer/ButtonPanelPLACEHOLDER/PanelContainer/MarginContainer/VBoxContainer/Minigame2"
@onready var minigame3_button : Button = $"../CanvasLayer/ButtonPanelPLACEHOLDER/PanelContainer/MarginContainer/VBoxContainer/Minigame3"


func _ready() -> void:
	minigame1_button.pressed.connect(_on_minigame1_pressed)
	minigame2_button.pressed.connect(_on_minigame2_pressed)
	minigame3_button.pressed.connect(_on_minigame3_pressed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if death_timer.is_stopped() == false && GlobalVars.is_in_minigame == true:
		SignalHub.gameOver.emit()
		print("FINISHED")
	
	if GlobalVars.finished_successfully == len(minigames_array):
		SignalHub.winGame.emit()
		print("FINISHED OK")

func _on_minigame1_pressed():
	get_node("../Minigames/Minigame1/CanvasLayer/ColorRect").visible = true
	GlobalVars.is_in_minigame = true
	print("Minigame1 pressed")
	

func _on_minigame2_pressed():
	get_node("../Minigames/Minigame2/CanvasLayer/ColorRect").visible = true
	GlobalVars.is_in_minigame = true
	print("Minigame2 pressed")

func _on_minigame3_pressed():
	get_node("../Minigames/Minigame3/CanvasLayer/ColorRect").visible = true
	GlobalVars.is_in_minigame = true
	print("Minigame3 pressed")
	
func _on_warning_start_timer_timeout() -> void:
	warning_sign.visible = true
	warning_sign.warning_timer.start()
	print("Warning starts time out")
