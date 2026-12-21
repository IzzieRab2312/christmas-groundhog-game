extends Node

@export var time = 0
@onready var label: Label = $ColorRect/Label
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start(time)


func time_left_round():
	var time_left = timer.time_left
	var minu = floor(time_left/60)
	var sec = int(time_left)%60
	return [minu,sec]

func _process(delta:float):
	label.text = "%02d:%02d"%time_left_round()

func _on_timer_timeout() -> void:
	SignalHub.gameOver.emit()
