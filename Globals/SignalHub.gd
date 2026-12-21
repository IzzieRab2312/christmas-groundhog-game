extends Node

signal minigameFinished
signal gameOver
signal winGame

func emit_minigame_finished():
	minigameFinished.emit()

func emit_game_over():
	gameOver.emit()

func emit_win_game():
	winGame.emit()
