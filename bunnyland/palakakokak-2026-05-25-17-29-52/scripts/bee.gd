extends RigidBody2D

@onready var game_manager: Node = %GameManager

var start_y
var float_speed = 3.5
var float_height = 80.0
var time = 0.0

func _ready():
	start_y = global_position.y

func _physics_process(delta):
	time += delta
	global_position.y = start_y + sin(time * float_speed) * float_height


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var y_delta = body.global_position.y - global_position.y
		var x_delta = abs(body.global_position.x - global_position.x)

		# Player landed on top
		if y_delta < -20:
			queue_free()
			body.jump()

		# Player touched side
		elif x_delta > 10 or y_delta >= -20:
			body.take_damage()
			
