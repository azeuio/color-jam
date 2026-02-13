class_name OrangeColorTraitGlassCannon extends OrangeColorTrait

var bonus_given := 0.

func _init() -> void:
	super._init(
		"Glass Cannon",
		"[On round start] Start with -50% health.\n[On attack] Deal +50% damage",
		[
			U.ActionType.GAME_START,
			U.ActionType.ATTACK,
			U.ActionType.TURN_START,
			U.ActionType.TURN_END
		]
	)
	self.self_aflicting = true

func apply(this: Player, _other: Player, action_type: U.ActionType) -> Dictionary:
	if action_type == U.ActionType.GAME_START:
		return {"hp": -this.health_points * 0.5}
	elif action_type == U.ActionType.TURN_START:
		bonus_given = 0
		return {}
	elif action_type == U.ActionType.TURN_END:
		if bonus_given > 0:
			return {"attack": -bonus_given}
	elif action_type == U.ActionType.ATTACK:
		if bonus_given > 0:
			return {}
		bonus_given = this.attack_points * 0.5
		return {"attack": bonus_given}
	return {}
