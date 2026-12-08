extends Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timeout.connect(_on_timeout)
	wait_time = LoadWordlist.game_time


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/game_end_scene.tscn")
