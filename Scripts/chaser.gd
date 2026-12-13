extends Area2D
var health : int = 25
var speed : int = 200
var screen_size
var damage = 10
@onready var sprite: Sprite2D = $Sprite2D
@onready var stop_animation: Timer = $StopAnimation



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	add_to_group("Enemy")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position -= (global_position - PlayerInfo.position) / speed
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if PlayerInfo.health <= 0:
		queue_free()
	
	if health <= 0:
		queue_free()

func Damage(amount: float):
	health -= amount
	sprite.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
	stop_animation.start()

func _on_stop_animation_timeout() -> void:
	sprite.self_modulate = Color(1.0, 1.0, 1.0, 1.0)

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("Damage") and body.is_in_group("Player"):
		body.Damage(damage)
