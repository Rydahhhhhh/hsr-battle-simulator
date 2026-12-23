@tool
class_name SRSimHighlighter extends SyntaxHighlighter

static var color_parser: Callable

@export var names := ["saber"]
@export var name_color := Color("DE935F")

@export var keywords := ["char", "lvl", "traces", "eidolons", "superimposition", "lightcone", "add", "stats", "count", "options", "set"]
@export var keyword_color := Color("B294BB")

@export var stats = ["hp", "hp%", "atk", "atk%", "def", "def%", "cr", "cd", "err", "er", "ehr", "spd", "efr", "wind%"]
@export var stat_color := Color("cc6666")

@export var number_color := Color("DE935F")
@export var symbol_color := Color("8ABEB7")
@export var string_color := Color("b5bd68")


func _get_line_syntax_highlighting(_line: int) -> Dictionary:
	return scan_colors(get_text_edit().get_line(_line))

var start: int = 0
var current: int = 0
var line: int = 1

var source: String

func _peek() -> String:
	if _is_at_end(): 
		return r'\0'
	return source[current]

func _peek_keyword() -> String:
	return source.substr(start, current - start)

func _is_at_end() -> bool:
	return current >= len(source)

func _advance() -> String:
	var c := source[current]
	current += 1
	return c

func _advance_until_x(x: String) -> void:
	while _peek() not in x:
		_advance()
		
		if _is_at_end():
			break

func scan_colors(_source: String) -> Dictionary:
	source = _source
	start = 0
	current = 0
	
	var colors: Dictionary
	var in_params := false
	
	while not _is_at_end():
		start = current
		_advance_until_x(" +=/,[]\n;\"#")
		
		var keyword := _peek_keyword()
		
		if keyword in ["saber"]:
			colors[start] = {"color": name_color}
			print("Added name color")
		if keyword in keywords:
			colors[start] = {"color": keyword_color}
			print("Added KW color")
		if keyword in stats:
			colors[start] = {"color": stat_color}
			print("Added stat color")
		
		print("	START: ", start)
		print("	CURRENT: ", current)
		print("	KW: ", keyword)
		print("	PK: '%s'" % _peek())
		
		if _peek() in '=,' and in_params:
			colors[start] = {"color": stat_color}
			print(colors.keys())
		
		if keyword.is_valid_float():
			colors[start] = {"color": number_color}
			print("Added float color")
		
		
		colors[current] = {"color": Color.WHITE}
		
		match _peek():
			"=":
				colors[current] = {"color": Color(0.37, 0.81, 0.95, 1.0)}
				print("Equal Colored")
			'"':
				pass
			'[':
				in_params = true
				print("Entered Params")
				#colors[current + 1] = {"color": Color.AQUAMARINE}
			']':
				in_params = false
				colors[current] = {"color": Color.WHITE}
				print("Exit Params")
		
		if _peek() == '#':
			colors[current] = {"color": Color.GRAY}
			colors[len(source)] = {"color": Color.WHITE}
			print("Comment Break")
			break
		
		current += 1
		start = current

	return colors
