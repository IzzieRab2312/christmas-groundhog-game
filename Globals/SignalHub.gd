extends Node

signal minigameFinished

func emit_minigame_finished():
	minigameFinished.emit()
