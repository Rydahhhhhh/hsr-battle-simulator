@tool
class_name SRSimHighlighter extends SyntaxHighlighter

@export var names := ["saber"]
@export var name_color := Color("DE935F")

@export var keywords := ["char", "lvl", "traces", "eidolons", "superimposition", "lightcone", "add", "stats", "count", "options", "set"]
@export var keyword_color := Color("B294BB")

@export var number_color := Color("DE935F")
@export var symbol_color := Color("8ABEB7")

func _get_line_syntax_highlighting(_line: int) -> Dictionary:
	var color_map: Dictionary
	return color_map
