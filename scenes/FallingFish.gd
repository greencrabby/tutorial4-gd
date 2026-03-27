extends RigidBody2D

@export var sceneName = "LoseScreen"

func _on_FallArea_body_entered(body):
	if body == self:
		return
	if body.get_name() == "Player":
		Global.lives -=1
		if (Global.lives == 0):
			get_tree().change_scene_to_file("res://scenes/LoseScreen.tscn")
		else:
			get_tree().call_deferred("change_scene_to_file",(str("res://scenes/" + sceneName + ".tscn")))
	else:
		queue_free()
