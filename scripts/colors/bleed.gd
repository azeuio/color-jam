class_name RedColorTraitBleed extends RedColorTrait

var stack = 0

func _init() -> void:
	super._init(
		"Bleed",
		"[On attack] Inflict bleeding effect to target",
		[
			U.ActionType.ATTACK,
			U.ActionType.ROUND_END
		]
	)

func apply(_this: Player, other: Player, action_type: U.ActionType) -> Dictionary:
	print("stack ", stack)
	if action_type == U.ActionType.ATTACK:
		stack += 1
		return {}
	else:
		return {"debuff_hp": -other.health_points / 20. * stack}
