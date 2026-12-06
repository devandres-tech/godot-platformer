extends CharacterBody2D
var direction: Vector2
var speed := 50
var player: CharacterBody2D
var health := 3
var is_exploding: bool = false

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
	# control shader paramter
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D.material, 'shader_parameter/Progress', 0.0, 0.2)
	tween.tween_property($AnimatedSprite2D.material, 'shader_parameter/Progress', 1.0, 0.5)

func explode():
	if is_exploding:
		return
	is_exploding = true
	$AudioStreamPlayer2D.play()
	speed = 0
	$AnimatedSprite2D.hide()
	$ExplosionSprite.show()
	$AnimationPlayer.play("explosion")
	await $AnimationPlayer.animation_finished
	queue_free()

func chain_reaction():
	# explode nearby drones
	for drone in get_tree().get_nodes_in_group("Drones"):
		if position.distance_to(drone.position) < 30:
			if not is_exploding:
				drone.explode()
	
	
	
	
	
	
	
