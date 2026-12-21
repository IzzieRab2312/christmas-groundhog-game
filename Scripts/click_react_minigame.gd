extends Control

@onready var clickable_object: Button = $Objects/ClickableObject
@onready var objectives: Array[Button] = [
	$Objectives/ReactiveObjective1,
	$Objectives/ReactiveObjective2,
	$Objectives/ReactiveObjective3
]
@onready var feedback_label: Label = $UI/FeedbackLabel

var selected_object = false
var active_objective = null
var score = 0
const WIN_SCORE = 5
var game_won = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	clickable_object.pressed.connect(_on_object_pressed)
	for o in objectives:
		o.pressed.connect(_on_objective_pressed.bind(o))
	
	_start_action_reaction()

func _on_object_pressed() -> void:
	selected_object = not selected_object #Para que cambie de estado al clicar
	if selected_object:
		feedback_label.text = "Object selected, wait for the objective to flash"
		clickable_object.modulate = Color.YELLOW
	else:
		feedback_label.text = "Object unselected"
		clickable_object.modulate = Color.WHITE

func _on_objective_pressed(o: Button) -> void:
	if not active_objective:
		feedback_label.text = "Too fast! Be patient"
		return
		
	if o != active_objective:
		feedback_label.text = "Wrong objective!"
		return
	
	if selected_object:
		score +=1
		selected_object = false
		clickable_object.modulate = Color.WHITE
		feedback_label.text = "Good job! %d more to go" % [WIN_SCORE-score]
		active_objective.modulate = Color.WHITE
		active_objective = null
		if score >= WIN_SCORE:
			#GAME SUCCESS SEÑAL
			game_won = true
	else:
		feedback_label.text = "Click an object first"

func _start_action_reaction()->void:
	while not game_won:
		var wait_time = randf_range(2.0, 7.0)
		await get_tree().create_timer(wait_time).timeout
		
		#Elegimos un objetive aleatorio
		active_objective = objectives.pick_random()
		active_objective.modulate = Color.YELLOW
		feedback_label.text = "Click on the object NOW!"
		
		var react_time = randf_range(1.5, 3.0)
		await get_tree().create_timer(react_time).timeout
		
		if active_objective != null:
			active_objective.modulate = Color.WHITE
			active_objective = null
		
