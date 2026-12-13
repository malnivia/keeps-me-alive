extends Area2D
var screen_size
var speed : float = 400.0
var distance : float = 100.0
@export var bullet : PackedScene
var can_shoot : bool = true
@onready var shoot_cd: Timer = $ShootCD
@onready var bullet_origin: Marker2D = $BulletOrigin
@onready var sprite: Sprite2D = $Sprite2D
@onready var stop_timer: Timer = $StopAnimation
var health : int = 20
var timer_has_timeout : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if can_shoot == false:
		position -= (position - PlayerInfo.position) /1000
	if can_shoot == true:
		shoot_cd.start()
		position -= PlayerInfo.position / 100
	if health <= 0:
		queue_free()
	if PlayerInfo.health <= 0:
		queue_free()
	position = position.clamp(Vector2.ZERO, screen_size)
	
func shot():
	var hazard = bullet.instantiate()
	add_sibling(hazard)
	hazard.velocity += PlayerInfo.position
	hazard.position = position

func Damage(amount: float):
	health -= amount
	sprite.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
	stop_timer.start()

func _on_stop_animation_timeout() -> void:
	sprite.self_modulate = Color(1.0, 1.0, 1.0, 1.0)

func _on_shoot_cd_timeout() -> void:
	shot()

func _on_detection_range_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		can_shoot = true

func _on_detection_range_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		can_shoot = false
