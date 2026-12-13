extends Resource

class_name WeaponSpawner
var all_weapons = [
	preload("res://Scenes/stick.tscn")
]
var all_super_weapons = [
	preload("res://Scenes/hammer.tscn")
]
#0 - melee, 1 - ranged
@export var weapons_available_byid: Array

func _init() -> void:
	for i in range(len(all_weapons)):
		weapons_available_byid.append(i)
	
func create_weapon() -> int:
	var weapon_id = weapons_available_byid[0]#.pick_random() if we ever get to it
	#weapons_available_byid.erase(weapon_id)
	return weapon_id

func get_weapon_stats(id: int) -> PackedScene:
	if id >= 10:
		return all_super_weapons[id-10]
	else:
		return all_weapons[id]
