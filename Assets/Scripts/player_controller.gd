extends CharacterBody2D
class_name PlayerController

@export var speed = 10.0
@export var left_spawn: Marker2D
@export var right_spawn: Marker2D
@export var inventory: Inventory

var speed_multiplier = 7.5
var direction = 0

# const SPEED = 300.0
# const JUMP_VELOCITY = -400.0
func _ready():
	# Position the player based on which side they entered from
	if GameManager.last_exit_side == "left":
		print("Spawned left")
		global_position = left_spawn.global_position
	elif GameManager.last_exit_side == "right":
		print("Spawned right")
		global_position = right_spawn.global_position
	else:
		# Default position if there's no previous data
		global_position = left_spawn.global_position

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if GameManager.dialogue_active:
		velocity = Vector2.ZERO
		return

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed * speed_multiplier
	else:
		velocity.x = move_toward(velocity.x, 0, speed * speed_multiplier)

	move_and_slide()

func collect(item):
	inventory.insert(item)
	if inventory.items.size() > 0:
		print("Successfully collected item")
