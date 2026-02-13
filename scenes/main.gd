extends Control

@export var player_1: Player
@export var player_2: Player

var action_of = {}
var turn_nb = 0

func _ready() -> void:
	GlobalData.player_turn_ended.connect(_on_player_turn_end)

func _on_player_turn_end(player: Player, action: Callable, action_type: U.ActionType):
	action_of.set(player, {
		"action": action,
		"type": action_type,
		"bonus": {}
	})
	
		

	if len(action_of) == 2:
		if turn_nb == 0:
			await apply_color(player_1, player_2, U.ActionType.GAME_START)
			await apply_color(player_2, player_1, U.ActionType.GAME_START)
		_turn_process()
		
func _turn_process():
	var first: Player = player_1
	var second: Player = player_2


	# ROUND_START
	print("round start")
	print(action_of)
	## Reset bonuses
	action_of[player_1]["bonus"].assign({"attack": 0, "defense": 0})
	action_of[player_2]["bonus"].assign({"attack": 0, "defense": 0})
	## Defense
	first.is_defending = action_of[first]["type"] == U.ActionType.DEFEND
	second.is_defending = action_of[second]["type"] == U.ActionType.DEFEND
	if first.is_defending:
		await first.defend()
	if second.is_defending:
		await second.defend()

	await apply_color(first, second, U.ActionType.ROUND_START)
	await apply_color(second, first, U.ActionType.ROUND_START)
	
	
	for origin_target in [[first, second], [second, first]]:
		var origin: Player = origin_target[0]
		var target: Player = origin_target[1]
		# TURN_START,
		print("turn start ", origin.name)
		await apply_color(origin, target, U.ActionType.TURN_START)
		
		var action_type = action_of[origin]["type"]
		await apply_color(origin, target, action_type)

		match action_type:
			U.ActionType.ATTACK:
				await origin.attack(target)
			U.ActionType.SPECIAL_1:
				await origin.special1(target)
			U.ActionType.SPECIAL_2:
				await origin.special2(target)
		# TURN_END
		print("turn end ", origin.name)
		await apply_color(origin, target, U.ActionType.TURN_END)
	# ROUND_END
	print("round end")
	await apply_color(first, second, U.ActionType.ROUND_END)
	await apply_color(second, first, U.ActionType.ROUND_END)
	
	
	## Reset defense stance
	player_1.is_defending = false
	player_2.is_defending = false
	## Reset bonuses
	action_of[player_1]["bonus"].assign({"attack": 0, "defense": 0})
	action_of[player_2]["bonus"].assign({"attack": 0, "defense": 0})
	
	
	turn_nb += 1
	action_of = {}
	GlobalData.round_ended.emit()
	
	#print(first.name, " acting ", U.ActionType.find_key(action_of[first]["type"]))
	#print(second.name, " acting ", U.ActionType.find_key(action_of[second]["type"]))
	
func apply_color(player: Player, target: Player, action_type: U.ActionType):
	var current_bonuses = {"attack": 0, "hp": 0, "debuff_attack": 0, "debuff_hp": 0}
	for ct in player.color_traits:
		if ct == null: continue
		if action_type in ct.active_on:
			print(player.name, " uses color ", ct.resource_name, " at ", U.ActionType.find_key(action_type))
			var bonuses = ct.apply(player, target, action_type)
			for b in bonuses:
				var val = current_bonuses.get_or_add(b, 0)
				current_bonuses[b] = val + bonuses[b]
	
	if current_bonuses["attack"] != 0:
		await player.set_bonus_attack(
			player.bonus_attack_points + current_bonuses["attack"],
			current_bonuses["attack"]
		)
	if current_bonuses["hp"] != 0:
		await player.set_bonus_hp(
			player.bonus_health_points + current_bonuses["hp"],
			current_bonuses["hp"]
		)
	if current_bonuses["debuff_hp"] != 0:
		await target.set_bonus_hp(
			target.bonus_health_points + current_bonuses["debuff_hp"],
			current_bonuses["debuff_hp"]
		)
		
	if current_bonuses["debuff_attack"] != 0:
		await target.set_bonus_attack(
			target.bonus_attack_points + current_bonuses["debuff_attack"],
			current_bonuses["debuff_attack"]
		)
	return current_bonuses
