extends CharacterBody2D
var direction: Vector2
var speed := 50
var player: CharacterBody2D
var health := 3

func _ready() -> void:
	print(get_tree().get_nodes_in_group("Drones"))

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
	explode()
	
func hit():
	health -= 1
	if health <= 0:
		explode()

func explode():
		speed = 0
		$AnimatedSprite2D.hide()
		$ExplosionSprite.show()
		$AnimationPlayer.play("explosion")
		await $AnimationPlayer.animation_finished
		# explode nearby drones
		for drone in get_tree().get_nodes_in_group("Drones"):
			if position.distance_to(drone.position) < 20:
				drone.explode()
		queue_free()
		# check if there are any drones nerby
		
		# if there is, eplode that drone
