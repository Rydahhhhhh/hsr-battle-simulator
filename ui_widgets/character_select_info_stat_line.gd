@tool
extends HBoxContainer

@onready var icon_display: TextureRect = $"Icon display"
@onready var stat_name_label: Label = $"Stat name label"
@onready var stat_value_flat_label: Label = $"Stat value flat label"
@onready var stat_value_percent_label: Label = $"Stat value percent label"

@export var icon: Texture2D
@export var stat_name: String

@export var flat_value: float
@export var percent_value: float

@export_tool_button("Refresh") var ref = _refresh

func _ready() -> void:
	_refresh()

func _refresh() -> void:
	icon_display.texture = icon
	stat_name_label.text = stat_name
	
	if flat_value == 0 and percent_value == 0:
		hide()
	
	stat_value_flat_label.text =  "" if flat_value == 0 else  str(flat_value)
	stat_value_percent_label.text =  "" if percent_value == 0 else str(percent_value)
