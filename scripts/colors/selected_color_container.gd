@tool
class_name ColorTraitButton extends PanelContainer

signal pressed

@export var selected_color: U.Colors
@export var is_on_left: bool = true
@export var for_self: bool = true
@export_tool_button("Update") var update_title_and_desc_action = update_color

@onready var title_label = $ColorContainer/HBoxContainer/TitleLabel
@onready var desc_label = $ColorContainer/DecscriptionLabel
@onready var badge = $ColorContainer/HBoxContainer/Badge

var color_trait: ColorTrait

#func _ready() -> void:
#	update_color(null)

func update_color(c):
	var color: U.Colors = c if c != null else selected_color
	if selected_color == null:
		set_title("unknown")
		set_description("unknown")
		return
	self.color_trait = U.colors[selected_color][int(for_self)].new()
	var title = "[self] " if self.color_trait.self_aflicting else " "
	set_title(title + self.color_trait.resource_name)
	set_description(self.color_trait.description)
	set_color(self.color_trait.color)

func set_title(text: String):
	title_label.text = "[b]" + U.bb_format(text)

func set_description(text: String):
	text = text.replace("[", "\n[").strip_edges()
	text = U.bb_format(text)
	desc_label.text = text
	
func set_color(color: Color):
	badge.modulate = color
	
func set_button_group(button_group: ButtonGroup):
	$Button.button_group = button_group
	
func set_color_trait(color_trait: ColorTrait):
	set_title(color_trait.get_title_formatted())
	set_description(color_trait.description)
	set_color(color_trait.color)

func _on_button_pressed() -> void:
	pressed.emit()
