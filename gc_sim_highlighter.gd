@tool
class_name GCSimHighlighter extends SyntaxHighlighter

const CHARS := ["Saber"]
const KEYWORDS := ["char", "lvl", "traces", "eidolons", "superimposition", "lightcone", "add", "stats", "count", "options"]

func _get_line_syntax_highlighting(lineno: int) -> Dictionary:
	var colors := {}
	
	var line := get_text_edit().get_line(lineno)
	
	return colors
