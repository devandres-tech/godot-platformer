extends Node2D

# preload bullet scene
var bullet_scene = preload("res://scenes/bullets/bullet.tscn")

func _ready() -> void:
	var light_tween = create_tween()
	# flicker effect
	light_tween.set_loops()
	light_tween.tween_property($PointLight2D2, "energy", 1.9, .5)
	light_tween.tween_property($PointLight2D2, "energy", 0.5, .5)

func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	# create an instance of bullet scene
	var bullet = bullet_scene.instantiate() as Area2D
	# assign it to the Bullets node we just created
	$Bullets.add_child(bullet)
	bullet.setup(pos, dir)
