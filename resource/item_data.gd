extends Resource
class_name ItemData

@export var name: String
@export var price: int
@export var icon: Texture2D
@export_multiline var description: String = ""

# Override in subclasses to apply the item's effect on purchase.
func apply_effect(gm: GameManager) -> void:
	pass
