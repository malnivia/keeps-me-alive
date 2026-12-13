extends Node
var floor_arena : int  #When advancing in game, this value will get higher, making faster and stronger mobs.
var can_spawn : bool = true

var Chaser = preload("res://Scenes/chaser.tscn")
var Shooter = preload("res://Scenes/shooter.tscn")
var Fighter = preload("res://Scenes/fighter.tscn")
var enemies : Array = [Chaser,Shooter]

var enemy_count
var wave_limit : int

var can_exit = false#
var in_exit_zone : bool = false

var boss_can_spawn : bool = false
var boss_died : bool = false
var boss_count
var boss_left
var boss_already_spawned : bool = false

@onready var spawn_1: Marker2D = $Spawn1
@onready var spawn_2: Marker2D = $Spawn2
@onready var spawn_timer: Timer = $SpawnTimer
@onready var exit: Node2D = $Exit
@onready var wave_timer: Timer = $WaveTimer
@onready var wave_count: Label = $WaveCount

func _ready() -> void:
	wave_limit = ArenaHandler.wave_limit
	wave_count.text = "Wave " + str(ArenaHandler.wave)
	if !ArenaHandler.arena_entered: 
		ArenaHandler.number_can_spawn = 1
		spawn_all()
		ArenaHandler.arena_entered = true

func _process(delta: float) -> void:
	var enemies_left = get_tree().get_nodes_in_group("Enemy")
	enemy_count = enemies_left.size()
	if enemy_count == 0 and ArenaHandler.number_can_spawn == 0:
		next_wave()
		
	if can_exit and in_exit_zone and Input.is_action_just_pressed("Interact"):
		get_tree().change_scene_to_file("res://Scenes/Preparation.tscn")
	
	if PlayerInfo.health <= 0:
		ArenaHandler.arena_entered = false
		ArenaHandler.wave = 1
		get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")
	
	if boss_count == 0:
		boss_died = true

	if ArenaHandler.wave >= wave_limit and boss_already_spawned == false:
		spawn_boss()

func spawn_boss():
	var boss = Fighter.instantiate()
	add_sibling(boss)
	boss.position = exit.position
	boss_can_spawn = false
	boss_already_spawned = true

func next_wave():
	can_exit = false
	ArenaHandler.number_can_spawn = ArenaHandler.wave
	ArenaHandler.wave += 1
	wave_count.text = "Wave " + str(ArenaHandler.wave)
	wave_timer.start(3)
	PlayerInfo.can_upgrade = true
	PlayerInfo.health += 50

func spawn_all():
	while ArenaHandler.number_can_spawn > 0:
		var enemy_result1 = enemies.pick_random()
		var enemy_1 = enemy_result1.instantiate()
		add_sibling(enemy_1)
		enemy_1.position = spawn_1.position
		
		var enemy_result2 = enemies.pick_random()
		var enemy_2 = enemy_result2.instantiate()
		add_sibling(enemy_2)
		enemy_2.position = spawn_2.position
		ArenaHandler.number_can_spawn -= 1
	can_exit = true

func _on_wave_timer_timeout() -> void:
	spawn_all()

func _on_exit_body_entered(body: Node2D) -> void:
	in_exit_zone = true

func _on_exit_body_exited(body: Node2D) -> void:
	in_exit_zone = false
