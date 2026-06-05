extends ItemData
class_name MultiplierItem

@export var multiplier: float = 2.0

func apply_effect(gm: GameManager) -> void:
	gm.shell_multiplier *= multiplier
