extends Label
@onready var word_list = LoadWordlist.played_words

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for word in word_list:
		text += word
		text += "\n"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
