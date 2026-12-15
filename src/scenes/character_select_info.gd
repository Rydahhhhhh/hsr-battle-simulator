@tool
extends MarginContainer


var min_size := Vector2()

func _get_minimum_size() -> Vector2:
	return min_size
#
#func _get_maximum_size() -> Vector2:
#	return Vector2(350, 0)

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		min_size = size
		
		
		#print(get_minimum_size())
