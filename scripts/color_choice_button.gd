class_name ColorChoiceButton extends PanelContainer

signal pressed(color_trait: ColorTrait)

@onready var label = $ColorChoiceButton/RichTextLabel
@onready var badge = $ColorChoiceButton/CenterContainer/Badge
@onready var selected = $ColorChoiceButton/CenterContainer/Selected
@onready var button: Button = $Button
var is_selected: bool = false
var color_trait: ColorTrait

func _ready() -> void:
	button.pressed.connect(func(): pressed.emit(color_trait))

func set_label(txt: String):
	label.text = txt

func set_color(color: Color):
	badge.modulate = color
	selected.modulate = badge.modulate
	#selected.modulate.s *= 0.95

func set_is_selected(val: bool):
	button.button_pressed = val
	
func set_button_group(bg: ButtonGroup):
	button.button_group = bg

func _on_button_toggled(toggled_on: bool) -> void:
	selected.visible = toggled_on
	is_selected = toggled_on
