extends Node

@onready var minigame_debug_placeholder: ColorRect = $"../CanvasLayer/MinigameDebugPLACEHOLDER"
@onready var warning_sign: StaticBody2D = $"../WarningSign"
@onready var warning_start_timer: Timer = $"../WarningStartTimer"
@onready var button_panel_placeholder: ColorRect = $"../CanvasLayer/ButtonPanelPLACEHOLDER"
@onready var minigame_button : Button = $"../CanvasLayer/ButtonPanelPLACEHOLDER/PanelContainer/MarginContainer/VBoxContainer/BotonMinijuego1"
@onready var death_timer: Timer=$"../WarningSign/DeathTimer"


##Variables que borraremos después
#Esto de minigame finished o failed se considerará si se pierde el tiempo o se sale del
#minijuego, no con un boton como ahora mismo esto es para simplificar primero.
@onready var minigame_finished : Button = $"../CanvasLayer/MinigameDebugPLACEHOLDER/PanelContainer/MarginContainer/HBoxContainer/Finished"
@onready var minigame_failed : Button = $"../CanvasLayer/MinigameDebugPLACEHOLDER/PanelContainer/MarginContainer/HBoxContainer/Failed"

func _ready() -> void:
	minigame_button.pressed.connect(_on_minigame_pressed)
	minigame_finished.pressed.connect(_on_minigame_finished)
	minigame_failed.pressed.connect(_on_minigame_failed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if death_timer.is_stopped() == false && GlobalVars.is_in_minigame == true:
		SignalHub.gameOver.emit()
		print("FINISHED")

func _on_minigame_pressed():
	minigame_debug_placeholder.visible = true
	GlobalVars.is_in_minigame = true
	print("Minigame pressed")

func _on_minigame_finished():
	minigame_debug_placeholder.visible = false
	SignalHub.emit_minigame_finished()
	GlobalVars.is_in_minigame=false
	print("Minigame finished")

func _on_minigame_failed():
	minigame_debug_placeholder.visible = false
	GlobalVars.is_in_minigame=false
	print("Minigame failed, exited early")

func _on_warning_start_timer_timeout() -> void:
	warning_sign.visible = true
	warning_sign.warning_timer.start()
	print("Warning starts time out")
