
extends Area2D
class_name HitboxComponent

func on_hit(area):
	if area is HurtboxComponent:
		print("É HurtboxComponent! Self:", self.name, ". O area é: ", area.name)
		area.deal_damage(1)
	else:
		print("Não é HurtboxComponent! Self: ", self.name, ", com pai ", self.get_parent())
