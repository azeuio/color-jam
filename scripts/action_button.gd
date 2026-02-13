class_name ActionButton extends PanelContainer

signal toggled(toggled_on: bool, act: Callable, type: U.ActionType)

@export var type: U.ActionType
@onready var label := $HBoxContainer/RichTextLabel
@onready var color1 := $HBoxContainer/CenterContainer/TextureRect
@onready var color2 := $HBoxContainer/CenterContainer/TextureRect2

func _ready() -> void:
	label.text = U.ActionType.find_key(type).replace("_", " ").capitalize()

func set_button_group(bg: ButtonGroup):
	$Button.button_group = bg

func set_label(txt: String):
	label.text = txt

func set_color1(c1: Color):
	color1.modulate = c1

func set_color2(c2: Color):
	color2.modulate = c2

func act(_this: PlayerUI, _other: PlayerUI, _type: U.ActionType):
	print("default action")

func set_disabled(val: bool):
	$Button.disabled = val

func _on_button_toggled(toggled_on: bool) -> void:
	toggled.emit(toggled_on, self.act, self.type)
