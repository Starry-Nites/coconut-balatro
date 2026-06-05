extends ItemData
class_name GoldBoostItem

@export var bonus_gold_per_round: int = 50

func apply_effect(gm: GameManager) -> void:
	gm.bonus_gold_per_round += bonus_gold_per_round
