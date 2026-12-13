extends Node

var settings_state : bool
var current_weapon_id : int #-1 - if no weapon held, if 10+ - super weapon
var current_weapon: PackedScene

var health : float = 100.0
var position: Vector2 
var can_upgrade: bool = false
func _ready() -> void:
	current_weapon_id = -1
	settings_state = false
	pass

func _process(delta: float) -> void:
	pass
