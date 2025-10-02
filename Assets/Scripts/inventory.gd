extends Resource

class_name Inventory

@export var items: Array[InvItem]

func insert(item: InvItem) -> void:
	if not has_item(item):
		items.append(item)
		print("Added item:", item)
	else:
		print("Item already in inventory:", item)

func has_item(item: InvItem) -> bool:
	return item in items
