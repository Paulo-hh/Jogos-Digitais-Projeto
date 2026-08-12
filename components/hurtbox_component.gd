
extends Area2D
class_name HurtboxComponent

@export var health_component: HealthComponent


func deal_damage(value):
	if health_component:
		health_component.receive_damage(value)
		print("Tem health_component. Chamando receive_damage")
	else:
		print("Não tem health_component")

func heal(value):
	if health_component:
		health_component.receive_heal(value)
