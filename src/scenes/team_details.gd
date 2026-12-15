@tool
extends Container

const CHILD_MIN_X: float = 350

@onready var children_rects: Dictionary[Node, Rect2]= {
	$Char1: Rect2(),
	$Char2: Rect2(),
	$Char3: Rect2(),
	$Char4: Rect2(),
}

@onready var char_1: MarginContainer = $Char1
@onready var char_2: MarginContainer = $Char2
@onready var char_3: MarginContainer = $Char3
@onready var char_4: MarginContainer = $Char4

var min_size := Vector2()

func _notification(what):
	if what == NOTIFICATION_PRE_SORT_CHILDREN:
		var ratio := size.x / CHILD_MIN_X
		
		var size_y =  max(
			char_4.get_minimum_size().y,
			char_4.get_minimum_size().y,
			char_4.get_minimum_size().y,
			char_4.get_minimum_size().y,
		)
		
		var char_1_rect := Rect2(0, 0, 350, size_y)
		var char_2_rect := Rect2(0, 0, 350, size_y)
		var char_3_rect := Rect2(0, 0, 350, size_y)
		var char_4_rect := Rect2(0, 0, 350, size_y)
		
		match ratio:
			1.0:
				char_2_rect.position.y = size_y
				char_3_rect.position.y = size_y * 2
				char_4_rect.position.y = size_y * 3
				
				min_size.y = size_y * 4
			2.0, 3.0:
				char_2_rect.position.x = CHILD_MIN_X
				char_4_rect.position.x = CHILD_MIN_X
				
				char_3_rect.position.y = size_y
				char_4_rect.position.y = size_y
				min_size.y = size_y * 2
			4.0:
				char_2_rect.position.x = CHILD_MIN_X
				char_3_rect.position.x = CHILD_MIN_X * 2
				char_4_rect.position.x = CHILD_MIN_X * 3
				min_size.y = size_y
		
		fit_child_in_rect(char_1, char_1_rect)
		fit_child_in_rect(char_2, char_2_rect)
		fit_child_in_rect(char_3, char_3_rect)
		fit_child_in_rect(char_4, char_4_rect)



func _get_minimum_size() -> Vector2:
	return min_size

func _get_allowed_size_flags_horizontal() -> PackedInt32Array:
	return PackedInt32Array()

func _get_allowed_size_flags_vertical() -> PackedInt32Array:
	return PackedInt32Array()
