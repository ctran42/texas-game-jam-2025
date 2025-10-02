extends Node2D

@onready var interactable: Area2D = $Interactable
@onready var rudy_sprite: Sprite2D = $Sprite2D
@export var item: InvItem
@export var player: PlayerController
@export var sprite_path: NodePath  # Drag the sprite into this slot in the editor

var spoken_to: bool = false
var left: bool = false
var sprite: Sprite2D
var stick_collected: bool = false  # Tracks if the stick was collected

func _ready() -> void:
	interactable.interact = _on_interact
	if sprite_path != null:
		sprite = get_node(sprite_path) as Sprite2D
		
	if GameManager.is_collected(item.name):
		sprite.visible = false
		left = true
		rudy_sprite.visible = false
	
func _on_interact():
	if not left:
		GameManager.dialogue_active = true
		#print("Dialogue Started")
		DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
		if not spoken_to:
			DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/rudy1.dialogue"))
			stick_collected = true
			spoken_to = true
		else:
			DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/rudy2.dialogue"))
	
func _on_dialogue_ended(resource):
	# print("Dialogue ended signal received for:", resource)
	player.collect(item)
	if stick_collected:
		sprite.visible = false
		stick_collected = false
		GameManager.mark_collected(item.name)
	GameManager.dialogue_active = false
	# print("Movement enabled")
