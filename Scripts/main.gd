extends Node

@export var mob_scene: PackedScene
var score

# Called when the node enters the scene tree for the first time.

func _on_minijuego_regalo_cogido() -> void:
		score += 1
		$HUD.update_score(score)
	
func game_over():
	$MobTimer.stop()
	$HUD.show_game_over()
	get_tree().call_group("regalos", "queue_free")

func new_game():
	score = 0
	$Minijuego.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")


func _on_mob_timer_timeout() -> void:
	var regalo = mob_scene.instantiate()
	regalo.position = Vector2(randf_range(0, get_viewport().get_visible_rect().size.x), -50)
	add_child(regalo)

func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$GameTimer.start()

func _on_game_timer_timeout():
	game_over()
	
func _process(delta):
	if not $GameTimer.is_stopped():
		$HUD.update_time($GameTimer.time_left)
