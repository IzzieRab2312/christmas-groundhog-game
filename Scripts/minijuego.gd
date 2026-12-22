extends Area2D
signal regalo_cogido


# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect().size
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
	#actualizar la posicición del jugador
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_h = velocity.x < 0


@export var speed = 800 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.


func _on_body_entered(body):
	body.queue_free() #borra el regalo que has cogido.
	regalo_cogido.emit()
	
	
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
	
