extends StaticBody2D
@onready var death_timer: Timer = $DeathTimer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_death_timer_timeout() -> void:
	self.visible = false
	print("Death timer timeout")
