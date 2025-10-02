extends Node

var current_area = 1
var area_path = "res://Assets/Scenes/Areas/"
var last_exit_side: String = "right"
var dialogue_active = false
var collected_items: Array = []
var complete_tasks = false

func is_collected(item_name: String) -> bool:
	return item_name in collected_items

func mark_collected(item_name: String) -> void:
	if not is_collected(item_name):
		collected_items.append(item_name)

func helped_cat() -> void:
	complete_tasks = true

func next_level():
	if current_area < 5:
		current_area += 1
		last_exit_side = "right"
		var full_path = area_path + "area_" + str(current_area) + ".tscn"
		get_tree().change_scene_to_file(full_path)
		#dprint("Player entered area " + str(current_area))
	elif complete_tasks:
		var full_path = area_path + "end.tscn"
		get_tree().change_scene_to_file(full_path)
		DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/end.dialogue"))
	elif is_collected("stick"):
		DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/excuse2.dialogue"))
	else:
		DialogueManager.show_example_dialogue_balloon(load("res://Assets/Scenes/Dialogue/excuse.dialogue"))

func prev_level():
	if current_area > 1:
		current_area -= 1
		last_exit_side = "left"
		var full_path = area_path + "area_" + str(current_area) + ".tscn"
		get_tree().change_scene_to_file(full_path)
		#print("Player entered area " + str(current_area))
