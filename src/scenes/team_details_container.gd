@tool
extends Container

const COL_MIN_X: float = 350

@onready var team_details: Container = $"Team Details"

func _notification(what):
	if what == NOTIFICATION_PRE_SORT_CHILDREN:
		var center := size.x / 2
		
		var rect := Rect2()
		
		var ratio := size.x / COL_MIN_X
		
		if ratio >= 4:
			rect.size.x = COL_MIN_X * 4
		elif ratio >= 2:
			rect.size.x = COL_MIN_X * 2
		else:
			rect.size.x = COL_MIN_X
		
		rect.size.y = team_details.get_minimum_size().y
		rect.position.x = center - (rect.size.x / 2)
		fit_child_in_rect(team_details, rect)
		
		team_details.queue_sort()

func _get_minimum_size() -> Vector2:
	if not is_node_ready():
		return Vector2(350, 0)
	
	return Vector2(350, team_details.size.y)

func _get_allowed_size_flags_horizontal() -> PackedInt32Array:
	return PackedInt32Array()

func _get_allowed_size_flags_vertical() -> PackedInt32Array:
	return PackedInt32Array()
