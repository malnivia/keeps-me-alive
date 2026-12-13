extends Node2D

@onready var children = get_children()
var current_slot: int
var all_slot_contents: Array
# -1 - empty, otherwise - id
func _ready() -> void:
	visible = false
	for i in range(len(children)):
		all_slot_contents.append(-1)
	current_slot = 0
	pass

func _process(delta: float) -> void:
	pass

func toggle_storage(state: bool) -> void:
	visible = state

func scroll(num: int) -> void:
	var temp = current_slot + num
	if temp >= 0 and temp < len(children):
		children[current_slot].get_node("Selected").visible = false
		children[current_slot + num].get_node("Selected").visible = true
		current_slot = temp

func move_weapon() -> void:
	var temp1 = all_slot_contents[current_slot]
	var temp2 = PlayerInfo.current_weapon_id
	all_slot_contents[current_slot] = temp2
	#children[current_slot].get_node("Sprite2D").texture = get_png
	$"../Player".update_weapon(temp1)
