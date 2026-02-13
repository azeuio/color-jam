extends ActionButton

func act(this: PlayerUI, other: PlayerUI, type: U.ActionType):
	print(this.name, " attacking ", other.name)
