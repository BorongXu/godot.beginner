extends Node2D

@export var score:int = 0
@export var slime_scene:PackedScene
@export var spawn_timer:Timer
@export var score_label:Label
@export var final_score_label:Label
@export var game_over_label:Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(20).timeout
	spawn_timer.wait_time = 2
	await get_tree().create_timer(20).timeout
	spawn_timer.wait_time = 1
	await get_tree().create_timer(20).timeout
	spawn_timer.wait_time = 0.5
	await get_tree().create_timer(20).timeout
	spawn_timer.wait_time = 0.1
	#await get_tree().create_timer(20).timeout
	#spawn_timer.wait_time = 0.05


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	score_label.text = "Score: " + str(score)
	final_score_label.text = "Your Score: " + str(score)


func _slime_spawner() -> void:
	var slime_node = slime_scene.instantiate()
	slime_node.position = Vector2(265,randf_range(50,115))
	get_tree().current_scene.add_child(slime_node)
	
func _show_game_over() -> void:
	game_over_label.visible = true
