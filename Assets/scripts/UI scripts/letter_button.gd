extends Button
@export var word_display: Node 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_on_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	var letter_count = 0
	var word_display_letter_count = 0
	for letter in word_display.text.length():
		if text == word_display.text[letter]:
			word_display_letter_count += 1
		pass
	for letter in LoadWordlist.max_word_length:
		if text == LoadWordlist.letters[letter]:
			letter_count += 1
	if word_display.text.length() < LoadWordlist.max_word_length && word_display_letter_count < letter_count:
		word_display.text += text
