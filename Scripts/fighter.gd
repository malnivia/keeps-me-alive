extends Area2D
var speed : float = 100.0
var can_impact : bool = false
var impact_indicator = preload("res://Scenes/impact.tscn")
var player
var can_move : bool = true
var touch_damage : int = 20
var impact_damage : int = 60
var health : int = 200
var screen_size
@onready var impacthitbox: CollisionShape2D = $Attack2/Impacthitbox
@onready var impact_cd: Timer = $ImpactCD
@onready var fighter: Area2D = $"."
@onready var movementcooldown: Timer = $MovementCooldown
@onready var collision: CollisionShape2D = $Collision

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	screen_size = get_viewport_rect().size

	

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if can_move:
		position -= (global_position - PlayerInfo.position) / speed
	if can_impact == true:
		impact_one()
		modulate.a = 0.0
	if Input.is_action_pressed("Interact"):
		print(can_move)
		print(can_impact)
		
	if PlayerInfo.health <= 0:
		queue_free()

	position = position.clamp(Vector2.ZERO, screen_size)
		
	if health <= 0:
		queue_free()
		
func impact_one():
	var indicator = impact_indicator.instantiate()
	add_sibling(indicator)
	indicator.global_position = player.global_position
	global_position = indicator.global_position
	print("Its working")
	can_impact = false
	can_move = false
	impact_cd.start()
	movementcooldown.start()
	collision.disabled = true
	



func _on_movement_cooldown_timeout() -> void: # Also the one that #
	can_move = true                           # Enables the impact#
	impacthitbox.disabled = false             #Hitbox by the way #
	$Impactdeactivate.start()
	$AudioStreamPlayer2D.play()
	collision.disabled = false
	modulate.a = 1

func _on_impact_cd_timeout() -> void:
	can_impact = true


func _on_impactdeactivate_timeout() -> void:
	impacthitbox.disabled = true


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		area.Damage()
		area.damage_by_enemy = touch_damage


func _on_attack_2_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		area.Damage()
		area.damage_by_enemy = impact_damage
		
func Damage():
	health -= PlayerInfo.damage
