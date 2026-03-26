class_name HeadAvatar extends Control



var skin_tone := Color(0.505, 0.505, 0.505, 1.0):
	set(value):
		skin_tone = value
		for node in skin_nodes:
			node.modulate = skin_tone
var eye_color := Color(0.4, 0.4, 0.4, 1.0):
	set(value):
		eye_color = value
		for node in eye_nodes:
			node.modulate = eye_color

var hair_color := Color():
	set(value):
		hair_color = value
		for node in hair_nodes:
			node.modulate = hair_color


@onready var hairs: Node2D = %hairs
@onready var noses: Node2D = %noses
@onready var eyes: Node2D = %eyes
@onready var heads: Node2D = %heads
@onready var ears: Node2D = %ears
@onready var necks: Node2D = %necks
@onready var brows: Node2D = %brows
@onready var mouths: Node2D = %mouths

var skin_nodes: Array[Node]
var hair_nodes: Array[Node]
var eye_nodes: Array[Node]

enum BodyPart {
	HAIR,
	NOSE,
	EYES,
	HEAD,
	EARS,
	NECK,
	BROWS,
	MOUTH
}

var _body_part_data: Dictionary[BodyPart, Array]

var _current_indices: Dictionary[BodyPart, int] = {
	BodyPart.HAIR: 0,
	BodyPart.EYES: 0,
	BodyPart.NOSE: 0,
	BodyPart.HEAD: 0,
	BodyPart.EARS: 0,
	BodyPart.NECK: 0,
	BodyPart.BROWS: 0,
	BodyPart.MOUTH: 0
}

func _ready() -> void:
	skin_nodes = get_tree().get_nodes_in_group("COLOR_skin")
	hair_nodes = get_tree().get_nodes_in_group("COLOR_hair")
	eye_nodes = get_tree().get_nodes_in_group("COLOR_eyes")
	
	_body_part_data[BodyPart.HAIR] = hairs.get_children()
	_body_part_data[BodyPart.EYES] = eyes.get_children()
	_body_part_data[BodyPart.NOSE] = noses.get_children()
	_body_part_data[BodyPart.HEAD] = heads.get_children()
	_body_part_data[BodyPart.EARS] = ears.get_children()
	_body_part_data[BodyPart.NECK] = necks.get_children()
	_body_part_data[BodyPart.BROWS]= brows.get_children()
	_body_part_data[BodyPart.MOUTH]= mouths.get_children()
	
	for child in $Control.get_children():
		if child.get_child_count() > 0:
			for part in child.get_children():
				part.visible = (part.get_index() == 0)


func _on_color_changed(color: Color, body_part: Picker.PartColor) -> void:
	match body_part:
		Picker.PartColor.SKIN:
			skin_tone = color
		Picker.PartColor.EYES:
			eye_color = color
		Picker.PartColor.HAIR:
			hair_color = color

func change_bodypart(partname: String, shift_idx: int):
	var part = BodyPart.get(partname)
	var parts := _body_part_data[part]
	if parts.is_empty():
		return

	var current_idx := _current_indices[part]
	parts[current_idx].visible = false

	current_idx = (current_idx + shift_idx) % parts.size()
	if current_idx < 0:
		current_idx += parts.size()

	_current_indices[part] = current_idx

	parts[current_idx].visible = true
