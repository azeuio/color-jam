class_name PlayerUI extends HBoxContainer

const color_choice_scene = preload("res://scenes/color_choice_button.tscn")

@export var player: Player
@export var sidebar_container: Container
@export var main_container: Container
@export var color_choice: Container
@export var action_ui: Container
@export var action_container: ActionsContainer
@export var confirm_action_button: Button

var sidebar_button_group: ButtonGroup
var color_choice_button_group: ButtonGroup

func _ready() -> void:
	_setup_sidebar()
	_setup_color_choice()
	action_container.set_disabled(true)
	confirm_action_button.disabled = true
	GlobalData.round_ended.connect(_on_round_ended)
	GlobalData.player_lost.connect(_on_game_ended)

func _setup_sidebar():
	sidebar_button_group = ButtonGroup.new()
	sidebar_button_group.allow_unpress = true
	sidebar_button_group.pressed.connect(func f(button: BaseButton): _on_equiped_color_selection_changed(button.get_parent(), button.button_pressed))
	for child in sidebar_container.get_children():
		if child is ColorTraitButton:
			child.set_button_group(sidebar_button_group)


func _setup_color_choice():
	color_choice_button_group = ButtonGroup.new()
	for c in color_choice.get_children():
		c.queue_free()
	for color in U.colors:
		for version in U.colors.get(color):
			var ct: ColorTrait = version.new()
			var btn: ColorChoiceButton = color_choice_scene.instantiate()
			btn.color_trait = ct
			color_choice.add_child(btn)
			btn.set_label(ct.get_title_formatted())
			btn.set_color(ct.color)
			btn.set_button_group(color_choice_button_group)
			btn.pressed.connect(_on_color_trait_changed)

func _on_color_trait_changed(color_trait: ColorTrait):
	var ct_btn: ColorTraitButton = sidebar_button_group.get_pressed_button().get_parent()
	ct_btn.set_color_trait(color_trait)
	self.player.set_color_trait(ct_btn.get_index(), color_trait)
	
	for action_btn in action_container.get_children():
		if not action_btn is ActionButton: continue
		if not action_btn.type in color_trait.active_on: continue
		if ct_btn.get_index() == 0:
			action_btn.set_color1(color_trait.color)
		elif ct_btn.get_index() == 1:
			action_btn.set_color2(color_trait.color)
	
	if player.color_traits[0] != null and player.color_traits[1] != null:
		action_container.set_disabled(false)
		confirm_action_button.disabled = false

func _on_equiped_color_selection_changed(color_trait_button: ColorTraitButton, pressed: bool):
	if not pressed:
		color_choice.visible = false
		action_ui.visible = true
		return
	action_ui.visible = false
	color_choice.visible = true
	for choice in color_choice.get_children():
		if not choice is ColorChoiceButton: continue
		if not color_trait_button.color_trait:
			choice.set_is_selected(false)
			continue
		choice.set_is_selected(
			choice.color_trait.resource_name == color_trait_button.color_trait.resource_name)


func _on_confirm_action_button_pressed() -> void:
	confirm_action_button.disabled = true
	action_container.set_disabled(true)
	GlobalData.player_turn_ended.emit(self.player, action_container.action_selected, action_container.action_type)

func _on_round_ended():
	confirm_action_button.disabled = GlobalData.game_ended
	action_container.set_disabled(GlobalData.game_ended)

func _on_game_ended(_player):
	confirm_action_button.disabled = true
	action_container.set_disabled(true)
