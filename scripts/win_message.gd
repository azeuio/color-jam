extends PanelContainer

@export var player: Player
@onready var label: RichTextLabel = $RichTextLabel

func _ready() -> void:
	visible = false
	GlobalData.player_lost.connect(_on_player_lost)
	
func _on_player_lost(p: Player):
	self.visible = true
	if p == player:
		label.text = "[b]You Lost[/b]"
	else:
		label.text = "[rainbow freq=0.2][wave amp=50 freq=3][b]You WIN![/b][/wave][/rainbow]"
