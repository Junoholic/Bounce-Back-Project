extends AnimatableBody2D


@export var fanStrength := 1500.0
var playerBody: RigidBody2D = null

func _physics_process(delta: float) -> void:
	if playerBody:
		playerBody.apply_central_force(Vector2(0, -fanStrength))


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("ball"):
		playerBody = body
	pass # Replace with function body.



func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("ball"):
		playerBody = null
	pass # Replace with function body.
