class_name GreenColorTraitGlassCannon extends GreenColorTrait

var bonus_given := 0.

func _init() -> void:
	super._init(
		"Heal",
		"[On Special 1] Heal +100% for attack points\n[On Special 2] Steal +50% attack points from enemy health pool",
		[
			U.ActionType.SPECIAL_1,
			U.ActionType.SPECIAL_2,
		]
	)
	self.self_aflicting = true

func apply(this: Player, _other: Player, action_type: U.ActionType) -> Dictionary:
	if action_type == U.ActionType.SPECIAL_1:
		return {"hp": this.attack_points}
	else:
		bonus_given = 0
		return {"hp": this.attack_points * 0.5, "debuff_hp": -this.attack_points * 0.5}
