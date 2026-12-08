extends Node
signal score_change(score_added: int)
var dict = LoadWordlist.word_dict
var used_words: Array
@export var submit_button: Node
@export var word_display: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	submit_button.word_received.connect(_on_submit_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_submit_button_pressed(input: String) -> void:
	var letters = LoadWordlist.letters
	print(letters)
	var input_arr: Array
	var letters_arr: Array
	for char in input:
		input_arr.append(char)
	for char in letters:
		letters_arr.append(char)
	for char in input_arr:
		var valid_letter = false
		for letter in letters_arr:
			if char == letter:
				valid_letter = true
				letters_arr.erase(char)
		if !valid_letter:
			return
			
	if dict.has(input) && input.length() >= 3 && !used_words.has(input):
		var score = input.length() * 100
		score_change.emit(score)
		used_words.append(input)
		LoadWordlist.played_words.append(input)
		word_display.text = ""
