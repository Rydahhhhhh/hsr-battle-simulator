@tool
extends HBoxContainer

@onready var icon_display: TextureRect = $"Icon display"
@onready var stat_name_label: Label = $"Stat name label"

@onready var stat_value_flat_label: Label = $"Stat value flat label"
@onready var stat_value_percent_label: Label = $"Stat value percent label"

@export var icon: Texture2D
@export var stat_name: String
@export var can_hide := true

@export var flat_value: float: set = _set_flat_value
@export var percent_value: float: set = _set_percent_value


func _set_flat_value(value: float) -> void:
	flat_value = value
	_refresh()

func _set_percent_value(value: float) -> void:
	percent_value = value
	_refresh()

func _ready() -> void:
	_refresh()

func _refresh() -> void:
	if not is_node_ready():
		return
	
	icon_display.texture = icon
	stat_name_label.text = stat_name
	
	if can_hide and not flat_value and not percent_value:
		hide()
		return
	else:
		show()
	
	stat_value_flat_label.text = str(flat_value) if flat_value else ""
	stat_value_percent_label.text = (str(percent_value) + "%") if percent_value else ""
