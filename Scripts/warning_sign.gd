extends StaticBody2D
@export var warning_start_timer : Timer

@onready var warning_timer: Timer = $WarningTimer
@onready var death_timer: Timer = $DeathTimer
@onready var warning_sign: StaticBody2D = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_warning_timer_timeout() -> void:
	death_timer.start()
	print("Warning timer timeout and death start")

func _on_death_timer_timeout() -> void:
	warning_sign.visible = false
	warning_start_timer.start()
	print("Death timer time out")
