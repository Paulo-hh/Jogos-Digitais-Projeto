
extends CharacterBody2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 50.0
const JUMP_VELOCITY = -300.0

# depois preciso mudar pra Array[Resource]
@export var abilities: Array[PackedScene]
@export var health_component: HealthComponent

func _ready():
	health_component.died.connect(on_character_died)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if anim.animation != "attack" or not anim.is_playing(): # AQUI
		if is_on_floor():
			print("Verdadeiro!")
			if direction > 0:
				anim.flip_h = false
				anim.play("walk")
			elif direction < 0:
				anim.flip_h = true
				anim.play("walk")
			else:
				anim.play("idle")
		else:
			anim.play("jump")
	else:
		print("É attack")
	
	move_and_slide()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		attack()

func attack():
	if abilities.is_empty():
		print("O personagem ", self.name, " não tem ataques configurados")
		return
	
	if anim.animation == "attack":
		return
	
	var attack_scene = abilities[0]
	var attack = attack_scene.instantiate()
	add_child(attack)
	attack.attack()
	
	anim.play("attack")

func on_character_died():
	queue_free()
