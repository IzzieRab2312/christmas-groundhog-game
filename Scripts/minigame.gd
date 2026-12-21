extends Node
class_name Minigame

@export var minigame_name : String = ""
@onready var name_label: Label = $CanvasLayer/ColorRect/PanelContainer/MarginContainer/HBoxContainer/NameLabel
@onready var minigame_finished: Button = $CanvasLayer/ColorRect/PanelContainer/MarginContainer/HBoxContainer/Finished
@onready var minigame_failed: Button = $CanvasLayer/ColorRect/PanelContainer/MarginContainer/HBoxContainer/Failed
@onready var color_rect: ColorRect = $CanvasLayer/ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name_label.text = minigame_name
	minigame_finished.pressed.connect(_on_minigame_finished)
	minigame_failed.pressed.connect(_on_minigame_failed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_minigame_finished():
	color_rect.visible = false
	SignalHub.emit_minigame_finished()
	GlobalVars.is_in_minigame=false
	GlobalVars.finished_successfully += 1
	print("Minigame finished")

func _on_minigame_failed():
	color_rect.visible = false
	GlobalVars.is_in_minigame=false
	print("Minigame failed, exited early")
