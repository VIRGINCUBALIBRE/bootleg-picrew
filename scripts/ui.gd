class_name UI extends Control



@onready var pickers := [%SkinPicker, %EyePicker, %HairPicker]
@onready var avatar : HeadAvatar = %Avatar


func _ready() -> void:
	for picker in pickers:
		picker.color_changed.connect(avatar._on_color_changed.bind(picker.body_part))
		
		avatar._on_color_changed(picker.color, picker.body_part)
	
	for option in get_tree().get_nodes_in_group("options"):
		for child in option.get_children():
			if child is TextureButton:
				var direction = "left" if child.flip_h else "right"
				child.pressed.connect(_on_arrow_pressed.bind(option, direction))

func _on_arrow_pressed(option, direction):
	avatar.change_bodypart(option.name, 1 if direction == "right" else -1)
