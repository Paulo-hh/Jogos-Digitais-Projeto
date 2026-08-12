
extends Node2D
class_name HealthComponent

signal died

@export var max_health: float = 3
var cur_health: float = max_health


func receive_damage(value: float):
	if value < 0:
		return
	
	cur_health -= value
	if cur_health <= 0:
		died.emit()
	
	print("Tomei dano! Vida atual: ", cur_health)

func receive_heal(value: float):
	if value < 0:
		return
	
	cur_health += value
	if cur_health > max_health:
		cur_health = max_health


func buff_max_health(value):
	if value < 0:
		return
	
	max_health += value
	cur_health += value

func debuff_max_health(value):
	if value < 0:
		return
	
	max_health -= value
	if max_health < 1:
		max_health = 1
	
	cur_health -= value
	if cur_health <= 0:
		cur_health = 1
