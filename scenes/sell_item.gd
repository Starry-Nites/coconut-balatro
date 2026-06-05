extends Control
class_name SellItem

@onready var item_frame: TextureRect = $VBoxContainer/TextureRect
@onready var name_label: Label = $VBoxContainer/Label
@onready var price_label: Label = $VBoxContainer/Price

var hovering: bool = false
var item_data: ItemData = null
# temporary solution for sprite scaling
const SCALE_FACTOR: float = 10.0

func setup_slot(data: ItemData) -> void:
	item_data = data
	name_label.text = item_data.name
	print(item_data.name)
	price_label.text = str(item_data.price)
	item_frame.texture = item_data.icon

func _process(delta: float) -> void:
	if is_mouse_over_item():
		hovering = true
		item_frame.scale = Vector2(1.2, 1.2)
	else:
		hovering = false
		item_frame.scale = Vector2(1.0, 1.0)

func is_mouse_over_item() -> bool:
	var mouse_pos: Vector2 = get_global_mouse_position()
	var sprite_rect = Rect2(item_frame.global_position, item_frame.texture.get_size() * SCALE_FACTOR)

	return sprite_rect.has_point(mouse_pos)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and hovering:
			if GameManager.try_purchase_item(item_data):
				# add card bought effect
				self.queue_free()
			else:
				# show error message
				pass
