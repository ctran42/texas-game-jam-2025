extends Node2D

@onready var interactable: Area2D = $Interactable
@export var ball: InvItem
@export var player: PlayerController

func _ready() -> void:
	interactable.interact = _on_interact
	
func _on_interact():
	if not GameManager.complete_tasks:
		GameManager.dialogue_active = true
		#print("Movement disabled")
		DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
		if player.inventory.has_item(ball):
			DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/cat2.dialogue"))
			GameManager.helped_cat()
		else:
			DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/cat1.dialogue"))
	
func _on_dialogue_ended(resource):
	# print("Dialogue ended signal received for:", resource)
	GameManager.dialogue_active = false
	# print("Movement enabled")
