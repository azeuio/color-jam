class_name Player extends Node2D

@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var particles: CPUParticles2D = $CPUParticles2D
@onready var particles2: CPUParticles2D = $CPUParticles2D2
@export var defend_texture: Array[Texture2D]
@export var special_texture: Array[Texture2D]
@export var weapon: Array[Sprite2D]

var health_points := 100.
var attack_points := 10.
var speed_points := 10.
var bonus_health_points := 0.
		
var bonus_attack_points := 0.
var bonus_speed_points := 0.
var is_defending := false
var color_traits: Array[ColorTrait] = [null, null]

var player_info: PlayerInfo

@onready var coat: Sprite2D = $body/coat
@onready var belt: Sprite2D = $body/belt
@export var shield_bottom: Texture2D
@export var shield_top: Texture2D
func set_color_trait(idx: int, ct: ColorTrait):
	color_traits[idx] = ct
	
	if idx == 0:
		coat.self_modulate = ct.color
		particles.modulate = ct.color
		
	if idx == 1:
		belt.self_modulate = ct.color
		particles2.modulate = ct.color
	
	weapon[idx].modulate = ct.color


func make_particle_texture(
	base_tex: Texture2D,
	overlay_tex: Texture2D,
	base_color: Color,
	overlay_color: Color
) -> Texture2D:

	var base_img := base_tex.get_image()
	var overlay_img := overlay_tex.get_image()

	#base_img.lock()
	#overlay_img.lock()

	for y in base_img.get_height():
		for x in base_img.get_width():
			var base_px = base_img.get_pixel(x, y) * base_color
			var overlay_px = overlay_img.get_pixel(x, y) * overlay_color

			# Alpha blend overlay on top
			var out = base_px.lerp(overlay_px, overlay_px.a)
			base_img.set_pixel(x, y, out)

	#base_img.unlock()
	#overlay_img.unlock()

	return ImageTexture.create_from_image(base_img)

func set_bonus_hp(p: float, delta: float = 0):
	bonus_health_points = p
	if delta != 0:
		await player_info.set_bonus_hp(delta)
	if bonus_health_points < 0:
		health_points += bonus_health_points
		bonus_health_points = 0
		await player_info.set_hp(health_points)
		await player_info.set_bonus_hp(0, null)

func set_bonus_attack(p: float, delta: float = 0):
	bonus_attack_points = p
	if delta != 0:
		await player_info.set_bonus_attack(delta)

func set_bonus_speed(p: float, delta: float = 0):
	bonus_speed_points = p
	if delta != 0:
		await player_info.set_bonus_speed(delta)

func _ready() -> void:
	GlobalData.player_turn_ended.connect(_on_turn_end)
	GlobalData.round_ended.connect(_on_round_end)

func _on_round_end():
	player_info.clear_bonuses()
	await player_info.set_bonus_hp(bonus_health_points, null)
	await player_info.set_bonus_attack(bonus_attack_points, null)
	await player_info.set_bonus_speed(bonus_speed_points, null)
	if health_points <= 0:
		GlobalData.player_lost.emit(self)

func _on_turn_end(player: Player, _action: Callable, action_type: U.ActionType):
	if player != self: return
	print(player.name, " chose ", U.ActionType.find_key(action_type))

func hit_for(points: float):
	var orig_bonus = bonus_health_points
	await player_info.set_bonus_hp(-points)
	self.bonus_health_points -= points

	if bonus_health_points < 0:
		var diff = orig_bonus - points
		self.bonus_health_points = 0
		self.health_points += diff
		await player_info.set_hp(self.health_points)

func attack(other: Player):
	print("attacking ", other.name)
	animation.play("attack")
	await animation.animation_finished
	await other.hit_for(self.attack_points + self.bonus_attack_points)

func defend():
	print("defend ", self.name)
	particles.texture = defend_texture[0]
	particles2.texture = defend_texture[1]
	animation.play("aura")
	await animation.animation_finished
	await player_info.set_bonus_hp(self.attack_points / 2)
	self.bonus_health_points += self.attack_points / 2

func special1(_other: Player):
	print("special 1")
	particles.texture = special_texture[0]
	particles2.texture = special_texture[1]
	animation.play("aura")
	await animation.animation_finished
	
func special2(_other: Player):
	print("special 2")
	particles.texture = special_texture[0]
	particles2.texture = special_texture[1]
	animation.play("aura")
	await animation.animation_finished
