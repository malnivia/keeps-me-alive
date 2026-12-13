class_name weapon
extends Node2D

@export var use_rate: float = 0.5
var last_use_time: float
var aim_angle: float
var can_be_used: bool = true

var damage: float 
var action_pressed: bool = false
func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass
	#global_rotation = lerp_angle(global_rotation, aim_angle, 40 * delta)
	#print(aim_angle, " ", self, global_rotation)
	
func set_aim_direction(aim_dir: Vector2) -> void:
	aim_angle = aim_dir.angle()

func _try_use() -> bool:
	#if not can_be_used:
	#	return false
	var temp: float = Time.get_unix_time_from_system()
	if (temp - last_use_time) < use_rate:
		return false
	
	last_use_time = temp
	_use()
	return true

func _use() -> void:
	pass

func toggle_att(state: bool) -> void:
	$AttackZone.monitoring = state
#This is where I start to stray out
