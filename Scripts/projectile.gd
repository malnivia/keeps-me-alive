extends Area2D
var speed = 200
var velocity = Vector2()
var id
var damage : int = 30

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += velocity * delta


func _on_lifetime_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("Damage") and body.is_in_group("Player") and body.can_take_damage:
		body.Damage(damage)
