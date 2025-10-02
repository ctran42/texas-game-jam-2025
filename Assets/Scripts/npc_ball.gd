extends Node2D

@onready var interactable: Area2D = $Interactable
@onready var sprite: Sprite2D = $Sprite2D  # <-- Reference to the visual sprite

@export var stick: InvItem
@export var ball: InvItem
@export var player: PlayerController

var ball_collected: bool = false  # Tracks if the ball was collected

func _ready() -> void:
	interactable.interact = _on_interact
	if player.inventory.has_item(ball):
		ball_collected = true
	
func _on_interact():
	if not ball_collected:
		GameManager.dialogue_active = true
		#print("Dialogue Started")
		DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
		if player.inventory.has_item(stick):
			DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/ball2.dialogue"))
			player.collect(ball)
			ball_collected = true
		else:
			DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/ball1.dialogue"))
	
func _on_dialogue_ended(resource):
	# print("Dialogue ended signal received for:", resource)
	GameManager.dialogue_active = false
	if ball_collected:
		sprite.visible = false
	# print("Movement enabled")
