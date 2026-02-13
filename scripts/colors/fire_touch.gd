class_name OrangeColorTraitFireTouch extends OrangeColorTrait

func _init() -> void:
	super._init(
		"Fire spirit",
		"[On Special 1] Increases attck power by +50%",
		[
			U.ActionType.SPECIAL_1
		]
	)

func apply(this: Player, _other: Player, action_type: U.ActionType) -> Dictionary:
	if action_type == U.ActionType.ATTACK: return {}
	return {"attack": (this.attack_points + this.bonus_attack_points) * 0.5}
