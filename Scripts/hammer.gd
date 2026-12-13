class_name Hammer
extends weapon


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage = 50
	use_rate = 3
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_rotation = lerp_angle(global_rotation, aim_angle, 40 * delta)

func _try_shoot() -> void:
	pass


func _on_attack_zone_area_entered(area: Area2D) -> void:
	if area.has_method("Damage"):
		area.Damage(damage)
