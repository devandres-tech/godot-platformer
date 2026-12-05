extends CharacterBody2D
var direction: Vector2
var speed := 50
var player: CharacterBody2D

func _on_detection_area_body_entered(player_body: Node2D) -> void:
	player = player_body

func _physics_process(_delta: float) -> void:
	if player:
		var dir = (player.global_position - global_position).normalized()
		velocity = dir * speed
		move_and_slide()

func _on_detection_area_body_exited(player_body: Node2D) -> void:
	if player == player_body:
		player = null


func _on_collision_area_body_entered(_body: Node2D) -> void:
	$ExplosionSprite.show()
	$AnimationPlayer.play("explosion")
