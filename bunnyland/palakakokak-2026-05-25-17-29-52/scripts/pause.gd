extends Node

@onready var pausepanel = get_tree().get_root().find_child("pausepanel", true, false)

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	pausepanel.hide()

func _process(_delta):
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = !get_tree().paused
		pausepanel.visible = get_tree().paused


func _on_button_pressed() -> void:
	get_tree().paused = false
	pausepanel.hide()


func _on_button_2_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
