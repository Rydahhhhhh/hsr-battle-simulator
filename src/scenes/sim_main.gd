@tool
extends Container

@onready var margin_container: MarginContainer = $MarginContainer

func _notification(what):
	if what == NOTIFICATION_PRE_SORT_CHILDREN:
		var rect := Rect2(0, 0, 0, size.y)
		
		var ratio := size.x / 350
		
		if ratio >= 4:
			rect.size.x = 350 * 4
		elif ratio >= 2:
			rect.size.x = 350 * 2
		else:
			rect.size.x = 350
		
		rect.position.x = size.x / 2 - rect.size.x / 2
		
		fit_child_in_rect(margin_container, rect)

func _get_minimum_size() -> Vector2:
	if not is_node_ready():
		return Vector2()
	return Vector2(0, margin_container.size.y)

#func position_children():
#	var rect := Rect2(8, 8, size.x - 16, 0)
#	
#	# Buttons
#	fit_child_in_rect(buttons_container, rect)
#	
#	# Divider
#	rect.position.y += buttons_container.get_bound_minimum_size().y
#	fit_child_in_rect(horizontal_divider, rect)
#	
#	# Team details
#	rect.position.y += horizontal_divider.get_bound_minimum_size().y
#	fit_child_in_rect(team_details, rect)
#	
#	# Div2
#	rect.position.y += team_details.get_bound_minimum_size().y
#	fit_child_in_rect(horizontal_divider_2, rect)
#	
#	# Div3
#	rect.position.y += horizontal_divider_2.get_bound_minimum_size().y
#	fit_child_in_rect(horizontal_divider_3, rect)
#	
#	return
#	
#func _get_maximum_size() -> Vector2:
#	return Vector2(1440.0, -1)
#
#func _get_minimum_size() -> Vector2:
#	return Vector2(350, 0)
