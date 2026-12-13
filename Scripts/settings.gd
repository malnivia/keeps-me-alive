extends Node2D

@onready var player = get_node("../Player")
var children = get_children()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	toggle_settings(PlayerInfo.settings_state)
	get_node("ColorRect").size = global_scale

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func toggle_settings(turned_on: bool):
	position = player.position
	visible = turned_on
	for node in children:
		if node.name.ends_with("Button"):
			node.disabled = !turned_on
	PlayerInfo.settings_state = turned_on
	get_tree().paused = turned_on


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_resume_button_pressed() -> void:
	toggle_settings(!PlayerInfo.settings_state)
