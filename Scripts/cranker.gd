extends Node2D

var in_crankerzone: bool
@onready var cranker_hint = get_node("CrankerHint")
@onready var player = get_node("../Player")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	in_crankerzone = false
	cranker_hint.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if in_crankerzone:
		#add a condition for having passed an arena level
		if Input.is_action_just_pressed("Interact") and PlayerInfo.can_upgrade:
			player.upgrade_weapon()
			#there is where we put the upgrade command

func _on_cranker_zone_body_entered(body: Node2D) -> void:
	in_crankerzone = true
	cranker_hint.visible = true

func _on_cranker_zone_body_exited(body: Node2D) -> void:
	in_crankerzone = false
	cranker_hint.visible = false
