extends Node

@warning_ignore("unused_signal")
signal player_turn_ended(player: Player, action: Callable, action_type: U.ActionType)

@warning_ignore("unused_signal")
signal round_ended

@warning_ignore("unused_signal")
signal player_lost(player: Player)

var game_ended: bool = false

func _ready() -> void:
	player_lost.connect(_on_game_end)
	
func _on_game_end(_player):
	game_ended = true
