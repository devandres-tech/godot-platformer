extends Node2D

# preload bullet scene
var bullet_scene = preload("res://scenes/bullets/bullet.tscn")

func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	# create an instance of bullet scene
	var bullet = bullet_scene.instantiate() as Area2D
	# assign it to the Bullets node we just created
	$Bullets.add_child(bullet)
	bullet.setup(pos, dir)
