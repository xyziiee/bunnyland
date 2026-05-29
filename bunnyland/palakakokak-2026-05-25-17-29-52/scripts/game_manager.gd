extends Node

@onready var points_label: Label = %PointsLabel

var current_points = 0


var hearts = 3

func add_point(amount := 1):
	current_points += amount


	points_label.text = "Points: " +  str(current_points)

func take_damage(amount := 1):
	hearts -= amount
	
	print("Hearts Left: ", hearts)

	if hearts <= 0:
		restart_game()

func restart_game():
	hearts = 3

	
	get_tree().reload_current_scene()
