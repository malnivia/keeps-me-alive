extends Area2D

var in_storage
@onready var storage_ui = get_node("../StoragePlace")
@onready var player = get_node("../Player")
var player_pos: Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	in_storage = false

func _process(delta: float) -> void:
	if in_storage:
		# -1 - left, 1 - right
		if Input.is_action_just_pressed("Scroll Left"):
			storage_ui.scroll(-1)
		if Input.is_action_just_pressed("Scroll Right"):
			storage_ui.scroll(1)
		if Input.is_action_just_pressed("Interact"):
			storage_ui.move_weapon()

func move_with_player(cords: Vector2) -> void:
	storage_ui.position = Vector2(cords.x - 500, cords.y - 300)
	
func _on_body_entered(body: Node2D) -> void:
	in_storage = true
	storage_ui.toggle_storage(true)

func _on_body_exited(body: Node2D) -> void:
	in_storage = false
	storage_ui.toggle_storage(false)
