extends OptionButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	selected = 0
	LoadWordlist.game_time = 60


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_select_timer_item_selected(index: int) -> void:
	match index:
		0:
			LoadWordlist.game_time = 60
		1:
			LoadWordlist.game_time = 120
		2:
			LoadWordlist.game_time = 180
		3:
			LoadWordlist.game_time = 30
