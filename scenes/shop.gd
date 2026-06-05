extends Control
class_name Shop

@export var shop_inventory: Array[ItemData] = []
@export var sell_item: PackedScene
@export var item_container: HBoxContainer

var player_gold: int = 100

func _ready() -> void:
	display_shop_items(shop_inventory)

func display_shop_items(items: Array[ItemData]) -> void:
	for child in item_container.get_children():
		child.queue_free()

	for item in items:
		var new_slot = sell_item.instantiate() as SellItem
		item_container.add_child(new_slot)
		new_slot.setup_slot(item)
