extends Node

signal minigameFinished
signal gameOver

func emit_minigame_finished():
	minigameFinished.emit()

func emit_game_over():
	gameOver.emit()
