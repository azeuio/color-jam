class_name GreenColorTrait extends ColorTrait

func _init(
	title_: String,
	description_: String,
	active_on_: Array[U.ActionType],
	is_passive_: bool = false,
) -> void:
	super._init(Color.GREEN_YELLOW, title_, description_, active_on_, is_passive_)
