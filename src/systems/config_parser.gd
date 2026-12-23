extends Node

static var REGEX_COMMENTS := RegEx.create_from_string("(?m)#.*$")
static var REGEX_TRAILING := RegEx.create_from_string(r"(?m)\s*;?\s*?$")

const CHARS_ALPHA := "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
const CHARS_NUMBERS := "0123456789"

const CHARS_PARAMS := CHARS_ALPHA + "%+_"
const CHARS_FLOAT := CHARS_NUMBERS + "."
const CHARS_ALPHA_NUMERIC := CHARS_NUMBERS + CHARS_ALPHA

var error_occured := false

func _ready() -> void:
	SRSimHighlighter.color_parser = parse_colors

func parse(source: String) -> void:
	source = REGEX_COMMENTS.sub(source, "", true) 
	source = REGEX_TRAILING.sub(source, "", true) 
	
	var scanner := Scanner.new(source)
	var stuff := scanner.scan_lines()
	
	print(stuff)

func parse_colors(source: String, highlighter: SRSimHighlighter) -> Dictionary:
	return Scanner.new(source).scan_colors(highlighter)

func error(line: int, message: String) -> void:
	report(line, "", message)

func report(line: int, where: String, message: String) -> void:
	push_error("[line " + str(line) + "] Error" + where + ": " + message)
	
	error_occured = true

class Scanner:
	var start: int = 0
	var current: int = 0
	var line: int = 1
	
	var source: String
	
	func _init(_source: String) -> void:
		source = _source
	
	func _advance_until(expect := "", delimiter := "\n ") -> String:
		while _peek() not in delimiter:
			if _peek() not in expect:
				ConfigParser.error(line, "Expected Character '%s' not '%s'" % [expect, _peek()])
				return ""
			
			_advance()
			
			if _is_at_end():
				break
		
		var keyword := _peek_keyword()
		
		if not _is_at_end():
			print("'%s' deleted" % _advance())
		
		start = current
		
		return keyword
	
	func _advance_int(delimiter := ' \n') -> int:
		return _advance_until(CHARS_NUMBERS, delimiter).to_int()
	
	func _advance_float(delimiter := ' \n') -> String:
		print("Capturing Float")
		
		var keyword := _advance_until(CHARS_NUMBERS, delimiter + '.')
		
		if _peek_behind() == '.':
			# Move the start point behind the already seen number
			start -= (len(keyword) + 1)
			
			# Now, this line will capture the whole float
			keyword = _advance_until(CHARS_NUMBERS, delimiter)
		
		print("Captured float: '%s'" % str(keyword.to_float()))
		print("Peek: '%s'" % _peek())
		print("KW: '%s'" % _peek_keyword())
		
		print("============")
		return keyword
	
	func _param_optional() -> Dictionary:
		if _advance() != '[':
			ConfigParser.error(line, "Expected '['.")
			return {}
		
		start += 1
		
		var params := {}
		while _peek() != ']':
			print(_peek())
			
			var kw := _advance_until(CHARS_PARAMS, "=")
			print(kw)
			
			params[kw] = _advance_float(",]")
			
			print(params)
			print(_peek())
			if _peek_behind() == "]":
				break
		
		return params
	
	func _param_int_seq(count: int, delimiter := ',\n') -> Array[float]:
		var nums: Array[float] = []
		
		for i in (count - 1):
			nums.append(_advance_int(delimiter))
		
		nums.append(_advance_int())
		
		return nums

	func _peek_keyword() -> String:
		return source.substr(start, current - start)

	#region Utils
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
	
	func _peek_behind() -> String:
		if _is_at_end(): return r'\0'
		if current == 0: 
			assert(false)
			return ""
		
		return source[current-1]
	
	func _peek() -> String:
		if _is_at_end(): 
			return r'\0'
		return source[current]
	
	func _peek_next() -> String:
		if _is_at_end(): 
			return r'\0'
		return source[current+1]
	
	func _is_alpha(c: String) -> bool:
		var o := ord(c)
		return (o >= 65 and o <= 90) or (o >= 97 and o <= 122)
	
	func _is_alpha_numeric(c: String) -> bool:
		return c.is_valid_float() or _is_alpha(c)
	#endregion

	var instructions: Array[Dictionary]
	var characters: Dictionary
	
	func scan_lines() -> Array[Dictionary]:
		instructions.clear()
		
		while not _is_at_end():
			start = current
			_scan_line()
			
			if ConfigParser.error_occured:
				instructions.clear()
				break
		
		breakpoint
		return instructions
	
	func _scan_line() -> void:
		var keyword := _advance_until(CHARS_ALPHA, " ")
		instructions.append({})
		
		if keyword in []:
			_character_name(keyword)
		
		match keyword:
			"options":
				pass
		
		return

	func _character_name(_name: String) -> void:
		var instruction := _peek_instruction()
		instruction.char = _name
		
		match _advance_until(CHARS_ALPHA):
			"char": _add_char()
			"add":
				match _advance_until(CHARS_ALPHA, "="):
					"lightcone":
						instruction.type = &"add_lightcone"
					"set":
						instruction.type = &"add_set"
					"stats":
						instruction.type = &"add_stats"
					_:
						ConfigParser.error(line, "Unexpected character.")
			_:
				ConfigParser.error(line, "Unexpected character.")
	
	func _add_char() -> void:
		var instruction := _peek_instruction()
		instruction.type = &"add_char"
		
		while _peek() != '\n':
			match _advance_until(CHARS_PARAMS, '='):
				"lvl": 
					instruction.lvl = {
						"num": _advance_int('/'), 
						"den": _advance_int()
					}
				"eidolons": 
					instruction.eidolons = _advance_int()
				"trace":
					instruction.trace = _param_int_seq(4)
				"+params":
					for k in ["lvl", "eidolons", "trace"]:
						if k not in instruction:
							ConfigParser.error(line, "'%s' must be provided before '+params'" % k)
							return
					
					instruction.params = _param_optional()
				var keyword:
					ConfigParser.error(line, "Unexpected keyword '%s'." % keyword)
		
		# Consumes the '\n' endline character
		_advance()
		start = current
	
	func _peek_instruction() -> Dictionary:
		return instructions[-1]
	
	#region COLORS
	func scan_colors(highlighter: SRSimHighlighter) -> Dictionary:
		var stats = ["hp", "hp%", "atk", "atk%", "def", "def%", "cr", "cd", "err", "er", "ehr", "spd", "efr", "wind%"]
		
		var colors: Dictionary
		var in_params := false
		
		while not _is_at_end():
			start = current
			_advance_until_x(" +=/,[]\n;\"#")
			
			var keyword := _peek_keyword()

			
			if keyword in ["saber"]:
				colors[start] = {"color": highlighter.name_color}
				print("Added name color")
			if keyword in ["char", "lvl", "add", "set", "lightcone", "superimpose", "stats", "eidolons", "trace"]:
				colors[start] = {"color": highlighter.keyword_color}
				print("Added KW color")
			if keyword in stats:
				colors[start] = {"color": highlighter.stat_color}
				print("Added stat color")
			#if keyword.is_valid_float():
			#	colors[start] = {"color": highlighter.number_color}
			#	print("Added float color")
			
			print("	START: ", start)
			print("	CURRENT: ", current)
			print("	KW: ", keyword)
			print("	PK: '%s'" % _peek())
			
			if _peek() in '=,' and in_params:
				colors[start] = {"color": highlighter.stat_color}
				print(colors.keys())
			
			if keyword.is_valid_float():
				colors[start] = {"color": highlighter.number_color}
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
