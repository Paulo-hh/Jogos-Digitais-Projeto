
extends Node2D

@onready var attack_animation: AnimationPlayer = $HitboxComponent/AnimationPlayer

func attack():
	attack_animation.play("attack")
	print("Atacando!")

func on_attack_ended():
	queue_free()
