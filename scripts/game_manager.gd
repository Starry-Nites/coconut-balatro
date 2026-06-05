extends Node

signal shell_count_changed(new_amount: int)

# global game state
var player_shell: int = 1000
var player_inventory: Array[ItemData] = []

# stats modified by purchased items
var shell_multiplier: float = 1.0
var bonus_gold_per_round: int = 0

func try_purchase_item(item: ItemData) -> bool:
	if player_shell >= item.price:
		player_shell -= item.price
		player_inventory.append(item)
		item.apply_effect(self)
		shell_count_changed.emit(player_shell)
		print("Purchased: ", item.name)
		return true
	else:
		print("Not enough gold!")
		return false
