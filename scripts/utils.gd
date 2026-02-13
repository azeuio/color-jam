@tool
class_name U extends Resource

enum ActionType {
	ATTACK,
	DEFEND,
	SPECIAL_1,
	SPECIAL_2,
	ROUND_START,
	TURN_START,
	TURN_END,
	ROUND_END,
	GAME_START
}

enum Colors {
	RED,
	ORANGE,
	YELLOW,
	GREEN,
	BLUE,
	INDIGO,
	VIOLET
}

static var colors: Dictionary[int, Array] = {
	Colors.RED: [RedColorTraitClottedBlood, RedColorTraitBleed],
	Colors.ORANGE: [OrangeColorTraitGlassCannon, OrangeColorTraitFireTouch],
	Colors.GREEN: [GreenColorTraitGlassCannon]
	#Colors.YELLOW: ["Sticky", "Sticky"],
	#Colors.GREEN: ["Heal", "Lifesteal"],
	#Colors.BLUE: ["Cool", "Slipery"],
	#Colors.INDIGO: ["Protected", "Bubble wrap"],
	#Colors.VIOLET: ["Tentacles", "Tentacles"]
}

static func bb_format(input: String):
	input = bb_format_special(input)
	input = bb_format_numbers(input)
	return input

static func bb_format_special(input: String):
	var regex = RegEx.new()
	regex.compile(r"\[.+\]")
	
	var match = regex.search_all(input)
	var formatted = input
	for i in range(match.size()):
		var full_match = match[i].get_string()
		var inside = full_match.trim_prefix("[").trim_suffix("]")
		var formatted_inside = inside
		if inside == "self":
			formatted_inside = "[color=cyan]"+ formatted_inside +"[/color]"
		formatted = formatted.replace(full_match, "[b][" + formatted_inside + "][/b]")
		
	return formatted

static func bb_format_numbers(input: String) -> String:
	var regex = RegEx.new()
	regex.compile(r"([+-~])([?!]?)([\d.]+%?)")
	
	var match = regex.search_all(input)
	var formatted = input

	for i in range(match.size()):
		var full_match = match[i].get_string()
		
		var sign_symbol = match[i].get_string(1)
		var modifier = match[i].get_string(2)
		var number = match[i].get_string(3)
		var display_sign = sign_symbol if modifier != "?" else ""
		var is_good = (int(sign_symbol == "+") - int(sign_symbol == "-"))
		var contrarian = (int(!modifier.contains("!")) * 2 - 1)
		is_good *= contrarian
		#print("sign_symbol=", sign_symbol)
		#print("modifier=", modifier)
		#print("modifier.contains('!')=", int(modifier.contains("!")) * 2 - 1)
		#print("is_good=", is_good)
		#print("contrarian=", contrarian)
		#print('(int(sign_symbol == "+") - int(sign_symbol == "-")) * -(int(modifier == "!x") * 2 - 1)=', int(sign_symbol == "+"), " - ", int(sign_symbol == "-"), " * ", -(int(modifier == "!x") * 2 - 1), "=", is_good)
		var color = "orange"
		if is_good > 0:
			color = "green"
		elif is_good < 0:
			color = "red"

		#var tmp = formatted
		#formatted = (
		#	tmp.substr(0, match[i].get_start()) +
		#	"[color="+ color +"]" + display_sign + number + "[/color]" +
		#	tmp.substr(match[i].get_end())
		#)
		
		formatted = formatted.replace(full_match, "[color="+ color +"]" + display_sign + number + "[/color]")

	return formatted

static func sleep(tree: SceneTree, t: float):
	await tree.create_timer(t).timeout
