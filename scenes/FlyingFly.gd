extends RigidBody2D

@export var speed = 600
@export var sceneName = "LoseScreen"

func _process(delta):
	position.x -= speed * delta

func _on_FallArea_body_entered(body):
	if body == self:
		return
	if body.name == "Player":
		get_tree().change_scene_to_file("res://scenes/" + sceneName + ".tscn")
	else:
		queue_free()
