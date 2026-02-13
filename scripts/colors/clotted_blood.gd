class_name RedColorTraitClottedBlood extends RedColorTrait

func _init() -> void:
	super._init(
		"Blood Ritual",
		"[On Special 1] Increases attack by damage taken",
		[
			U.ActionType.SPECIAL_1
		]
	)
	self.self_aflicting = true

func apply(this: Player, _other: Player, _action_type: U.ActionType) -> Dictionary:
	return {"attack": max(0, 100 - this.health_points)}
