@tool
extends Container

const CHAR_INFO := preload("res://src/scenes/character_select_info.gd")

@onready var char_1: CHAR_INFO = $GridContainer/Char1
@onready var char_2: CHAR_INFO = $GridContainer/Char2
@onready var char_3: CHAR_INFO = $GridContainer/Char3
@onready var char_4: CHAR_INFO = $GridContainer/Char4

@onready var char_info_arr: Array[CHAR_INFO] = [
	char_1,
	char_2,
	char_3,
	char_4,
]

@onready var visibility_btns: Array[Button] = [
	char_1.relic_info_visibility_btn,
	char_2.relic_info_visibility_btn,
	char_3.relic_info_visibility_btn,
	char_4.relic_info_visibility_btn,
]

@onready var grid_container: GridContainer = $GridContainer

var toggled_on := false

func _ready() -> void:
	for btn in visibility_btns:
		btn.pressed.connect(_toggle_relic_info_visability)

func _toggle_relic_info_visability():
	toggled_on = not toggled_on
	for c: CHAR_INFO in [char_1, char_2, char_3, char_4]:
		c.toggle_relic_info_visibility(toggled_on)
	
	#for char_container in chars:
	#	if char_container != except:
	#		char_container.relic_info_visibility_btn.set_block_signals(true)
	#		char_container.relic_info_visibility_btn.button_pressed = toggled_on
	#		char_container.relic_info_visibility_btn.set_block_signals(false)
	#		
	
	return

func _get_minimum_size() -> Vector2:
	if not is_node_ready():
		return Vector2.ZERO
	return Vector2(350, grid_container.size.y)

func _get_allowed_size_flags_horizontal() -> PackedInt32Array:
	return PackedInt32Array()

func _get_allowed_size_flags_vertical() -> PackedInt32Array:
	return PackedInt32Array()
