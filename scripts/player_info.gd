class_name PlayerInfo extends PanelContainer

@export var player: Player
@onready var name_label: RichTextLabel = $HBoxContainer/Name
@onready var hp_label: RichTextLabel = $HBoxContainer/HPLabel
@onready var attack_label: RichTextLabel = $HBoxContainer/AttackLabel
@onready var speed_label: RichTextLabel = $HBoxContainer/SpeedLabel
@onready var bonus_hp_label: RichTextLabel = $HBoxContainer/BonusHP
@onready var bonus_attack_label: RichTextLabel = $HBoxContainer/BonusAttack
@onready var bonus_speed_label: RichTextLabel = $HBoxContainer/BonusSpeed


func set_display_name(n: String):
	name_label.text = n

static func animate_hit(tree: SceneTree, label: RichTextLabel, duration: float = 0.5):
	var orig = label.text
	label.text = animate_hit_str(label.text)
	await U.sleep(tree, duration)
	label.text = orig

static func animate_hit_str(str_: String):
	return "[shake rate=100 level=10]" + str_ + "[/shake]"

static func animate_bump(tree: SceneTree, label: RichTextLabel, duration: float = 0.5):
	var orig = label.text
	#label.text = "[wave amp=25 freq=%.1f]" % (duration * len(label.text)) + label.text + "[/wave]"
	label.text = animate_bump_str(label.text)
	await U.sleep(tree, duration)
	label.text = orig
	
static func animate_bump_str(str_: String, duration: float = 0.25):
	return "[wave amp=%d freq=%.1f]" % [int(len(str_)) * 2, duration * len(str_)] + str_ + "[/wave]"

func clear_bonus(label: RichTextLabel):
	label.text = label.text.split(" ")[0]

func clear_bonuses():
	clear_bonus(bonus_hp_label)
	clear_bonus(bonus_attack_label)
	clear_bonus(bonus_speed_label)

func set_bonus(label: RichTextLabel, bonus: float, animation):
	var orig = label.text
	var orig_bonus: String = ""
	if bonus != 0:
		if bonus == int(bonus):
			orig_bonus = U.bb_format_numbers(" (%+02d)" % int(bonus))
		else:
			orig_bonus = U.bb_format_numbers(" (%+02.1f)" % bonus)
	
	if animation:
		label.text += animation.call(orig_bonus)
		await U.sleep(get_tree(), 0.25)
	label.text = orig + orig_bonus

func set_hp(hp: float, animation = PlayerInfo.animate_hit):
	if animation:
		#hp_label.text = "[shake rate=100 level=10]" + hp_label.text + "[/shake]"
		#await U.sleep(get_tree(), 0.5)
		await animation.call(get_tree(), hp_label)
	hp_label.text = "%02.1f Health" % hp
	if animation:
		await U.sleep(get_tree(), 0.5)

func set_bonus_hp(bonus: float, animation = PlayerInfo.animate_bump_str):
	await set_bonus(bonus_hp_label, bonus, animation)

func set_attack(ap: float, animation = PlayerInfo.animate_bump):
	if animation:
		await U.sleep(get_tree(), 0.5)
	attack_label.text = "%02.1f Attack" % ap
	if animation:
		await U.sleep(get_tree(), 0.5)

func set_bonus_attack(bonus: float, animation = PlayerInfo.animate_bump_str):
	await set_bonus(bonus_attack_label, bonus, animation)

func set_speed(speed: float, animation = PlayerInfo.animate_bump):
	if animation:
		await U.sleep(get_tree(), 0.5)
	speed_label.text = "%02.1f Speed" % speed
	if animation:
		await U.sleep(get_tree(), 0.5)

func set_bonus_speed(bonus: float, animation = PlayerInfo.animate_bump_str):
	await set_bonus(bonus_speed_label, bonus, animation)

func _ready() -> void:
	set_display_name(player.name)
	set_hp(player.health_points, null)
	set_attack(player.attack_points, null)
	set_speed(player.speed_points, null)
	
	player.player_info = self
