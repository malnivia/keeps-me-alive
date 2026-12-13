extends Node2D
var in_trashheap = false
@onready var trash_hint = get_node("TrashHint")
@onready var player = $"../Player"
@onready var weaponspawner = WeaponSpawner.new()
func _ready() -> void:
	trash_hint.visible = false

func _process(delta: float) -> void:
	if in_trashheap:
		if Input.is_action_just_pressed("Interact") and PlayerInfo.current_weapon_id == -1:
			var temp_id = weaponspawner.create_weapon()
			player.update_weapon(temp_id)
			print(PlayerInfo.current_weapon_id == -1)

func _on_trash_heap_area_body_entered(body: Node2D) -> void:
	in_trashheap = true
	trash_hint.visible = true

func _on_trash_heap_area_body_exited(body: Node2D) -> void:
	in_trashheap = false
	trash_hint.visible = false
