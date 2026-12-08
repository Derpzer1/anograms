extends Node
var file = FileAccess.open("res://Assets/words_alpha.txt", FileAccess.READ)
var words = file.get_as_text()
var word_dict = {}
var max_word_length: int
var game_time: int
var played_words: Array
var total_score: int
var letters: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	file.close()
	var words_array = words.split("\n", false)
	for word in words_array:
		word = word.strip_edges()
		word_dict[word] = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
