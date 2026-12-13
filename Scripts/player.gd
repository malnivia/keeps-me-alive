extends CharacterBody2D
var speed = 800
var can_take_damage: bool = true

@onready var camera = get_node("../PlayerCamera")
@onready var storage_place = get_node("../StorageZone")
@onready var player_weapon: Node2D = $CharacterWeapon
@onready var weaponspawner = WeaponSpawner.new()
@onready var animation = $Sprite

var pressed_actions = []
var past_actions = []
const directions = { &"Left": Vector2(-1, 0), &"Right": Vector2(1, 0), &"Up": Vector2(0, -1), &"Down": Vector2(0, 1) }

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_weapon(PlayerInfo.current_weapon_id)
	if camera: camera.move_with_player(position)
	add_to_group("Player")

func _input(event: InputEvent) -> void:
	#stays here, because it gets laggy in _process with action
	if event is InputEventKey:
		if OS.get_keycode_string(event.keycode) == "Escape":
			if event.pressed:
				get_node("../Settings").toggle_settings(!PlayerInfo.settings_state)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for d in directions:
		if Input.is_action_just_pressed(d):
			pressed_actions.push_back(d)
		if Input.is_action_just_released(d):
			pressed_actions.erase(d)
			
	var direction = Vector2.ZERO if pressed_actions.is_empty() else directions[pressed_actions[-1]]
	if direction:
		if direction[0] != 0:
			if direction[0] == -1:
				animation.flip_h = false
			elif direction[0] == 1:
				animation.flip_h = true
			animation.play("walk_side")
		elif direction[1] != 0:
			if direction[1] == -1:
				animation.play("walk_up")
			elif direction[1] == 1:
				animation.play("walk_down")
		velocity = direction * speed
		if camera: camera.move_with_player(position)
		if storage_place: storage_place.move_with_player(position)
	else:
		animation.play("default")
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.y = move_toward(velocity.y, 0, speed)

	if PlayerInfo.current_weapon:
		if Input.is_action_pressed("Attack"):
			player_weapon.toggle_attack(true)
		else:
			player_weapon.toggle_attack(false)
			
	PlayerInfo.position = position
	move_and_slide()

func update_weapon(new_weapon_id: int, from_trash: bool = false):
	if new_weapon_id != -1:
		var gained_weapon_scene = weaponspawner.get_weapon_stats(new_weapon_id)
		PlayerInfo.current_weapon = gained_weapon_scene
		player_weapon.equip_weapon(gained_weapon_scene)
	else:
		player_weapon.unequip_weapon()
		PlayerInfo.current_weapon = null
	PlayerInfo.current_weapon_id = new_weapon_id
	
func upgrade_weapon() -> void:
	if PlayerInfo.current_weapon_id != -1:
		update_weapon(PlayerInfo.current_weapon_id+10)
		#use get_weapon_stats to load a new texture to the player

func Damage(damage_by_enemy: float):
	if can_take_damage:
		PlayerInfo.health -= damage_by_enemy
		animation.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
		can_take_damage = false
		#print(PlayerInfo.health)
		$Iframend.start()

func _on_iframend_timeout() -> void:
	can_take_damage = true
	animation.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
