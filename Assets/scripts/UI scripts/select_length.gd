extends OptionButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	selected = 0
	LoadWordlist.max_word_length = 5

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_item_selected(index: int) -> void:
	match index:
		0:
			LoadWordlist.max_word_length = 5
		1:
			LoadWordlist.max_word_length = 6
		2:
			LoadWordlist.max_word_length = 7
