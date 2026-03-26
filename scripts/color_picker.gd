class_name Picker extends ColorPickerButton



@export var body_part: PartColor
var picker := get_picker()

enum PartColor { ## What BodyPart group does this picker affect?
	SKIN, ## Skin Tone
	EYES, ## Eye color
	HAIR  ## Hair color
}

func _ready() -> void:
	picker.color_mode = ColorPicker.MODE_HSV
	picker.can_add_swatches = false
	picker.color_modes_visible = false
	picker.presets_visible = false
