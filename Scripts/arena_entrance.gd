extends Area2D

var in_arena_entrance: bool 

func _ready() -> void:
	in_arena_entrance = false
	pass # Replace with function body.

func _process(delta: float) -> void:
	if in_arena_entrance:
		if Input.is_action_just_pressed("Interact"):
			get_tree().change_scene_to_file("res://Scenes/arena.tscn")

func _on_body_entered(body: Node2D) -> void:
	print("thing")
	in_arena_entrance = true

func _on_body_exited(body: Node2D) -> void:
	in_arena_entrance = false
