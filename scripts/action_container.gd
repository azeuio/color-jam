class_name ActionsContainer extends GridContainer

var action_selected: Callable
var action_type: U.ActionType
var button_group: ButtonGroup = ButtonGroup.new()

func _ready() -> void:
	for c in get_children():
		if not c is ActionButton: continue
		c.set_button_group(button_group)
		c.toggled.connect(_on_action_change)

func _on_action_change(toggled_on: bool, act: Callable, type: U.ActionType):
	if toggled_on:
		action_selected = act
		action_type = type

func set_disabled(val: bool):
	for c in get_children():
		if c is ActionButton:
			c.set_disabled(val)
