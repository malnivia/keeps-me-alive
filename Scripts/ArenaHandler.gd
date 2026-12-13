extends Node
var arena_entered : bool = false
var wave : int = 1
var number_can_spawn: int

var current_floor : int
var enemies_left
var enemy_count
var wave_limit : int = 4
var boss_left
var boss_count
var can_leave : bool = false

func _ready() -> void:
	current_floor = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PlayerInfo.health <= 0:
		current_floor = 1
	
	#enemies_left = get_tree().get_nodes_in_group("Enemy")
	#enemy_count = enemies_left.size()
	if is_inside_tree():
		boss_left = get_tree().get_nodes_in_group("Boss")
		boss_count = boss_left.size()
	if boss_count == 0:
		can_leave = true

func proceed():
	current_floor += 1
	wave_limit *= current_floor
