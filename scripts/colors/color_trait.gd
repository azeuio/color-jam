class_name ColorTrait extends Resource

var color: Color
var description: String
var self_aflicting: bool = false
var is_passive: bool = false
var active_on: Array[U.ActionType] = []

func _init(
	color_: Color,
	title_: String,
	description_: String,
	active_on_: Array[U.ActionType],
	is_passive_: bool = false,
) -> void:
	self.color = color_
	self.resource_name = title_
	self.description = description_
	self.active_on = active_on_
	self.is_passive = is_passive_

func get_title_formatted():
	return ("[self] " if self_aflicting else "") + self.resource_name

func apply(_this: Player, _other: Player, _action_type: U.ActionType) -> Dictionary:
	return {}
