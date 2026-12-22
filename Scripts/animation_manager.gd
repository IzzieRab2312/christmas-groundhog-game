extends Node
@onready var animated_sprite_2d: AnimatedSprite2D = $"../AnimatedSprite2D"

func cambiar_estado(estado: String) ->void:
	animated_sprite_2d.play(estado)

#para probar que funciona
func _ready() -> void:
	cambiar_estado("danger")
