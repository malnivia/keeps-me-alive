class_name CharacterWeapon
extends Node2D

@export var weapon_to_equip: PackedScene
var current_weapon : Weapon
@onready var character: Node2D = $".."

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	var mouse_pos : Vector2 = get_global_mouse_position()
	var mouse_dir : Vector2 = global_position.direction_to(mouse_pos)

	if current_weapon:
		current_weapon.set_aim_direction(mouse_dir)
		if Input.is_action_just_pressed("Attack"):
			current_weapon._try_use()

func equip_weapon(weapon_scene: PackedScene) -> void:
	unequip_weapon()
	current_weapon = weapon_scene.instantiate()
	add_child(current_weapon)
	current_weapon.global_position = global_position

func unequip_weapon() -> void:
	if current_weapon:
		current_weapon.queue_free()

func toggle_attack(state: bool) -> void:
	if state:
		if current_weapon._try_use():
			current_weapon.toggle_att(state)
	else:
		current_weapon.toggle_att(state)
	
func get_png() -> Texture2D:
	return current_weapon.get_node("Sprite2D").texture
