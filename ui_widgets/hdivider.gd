@tool
extends HBoxContainer

@onready var divider_label: Label = $"Divider label"
@onready var left_divider_color_rect: ColorRect = $"Left divider bar/Left divider color"
@onready var right_divider_color_rect: ColorRect = $"Right divider bar/Right divider color"

@export var text: String: set = _set_text
@export var color: Color: set = _set_color

func _ready() -> void:
	_update_divider_color()
	_update_text()

func _set_text(_text: String) -> void:
	text = _text
	if is_node_ready():
		_update_text()

func _update_text() -> void:
	divider_label.text = text

func _set_color(_color: Color) -> void:
	color = _color
	if is_node_ready():
		_update_divider_color()

func _update_divider_color() -> void:
	left_divider_color_rect.color = color
	right_divider_color_rect.color = color
