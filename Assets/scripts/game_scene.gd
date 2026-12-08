extends Control
var number_of_buttons = LoadWordlist.max_word_length
const letter_button_script = preload("res://Assets/scripts/UI scripts/letter_button.gd")
@export var letter_generator: Node
@export var container: Node
@export var submit_button: Node
@export var delete_button: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	letter_generator.letters_chosen.connect(generate_buttons)
	letter_generator.emit_letters()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func generate_buttons(letters: String) -> void:
	LoadWordlist.letters = letters
	print("generating buttons")
	var even_pos = 150
	var odd_pos = 150
	var letters_arr = letters.split("")
	for i in number_of_buttons:
		var button = Button.new()
		
		button.offset_transform_visual_only = false
		button.text = letters_arr[i]
		button.clip_text = false
		button.custom_minimum_size = Vector2(25, 25)
		button.set_script(letter_button_script)
		button.word_display = $Panel/Control/PanelContainer/Control/word_display
		button.position.y = 74
		button.name = "button" + str(i)
		if i == 0:
			button.position.x = 150
		elif i % 2 == 0:
			even_pos += 25
			button.position.x = even_pos
		else:
			odd_pos -= 25
			button.position.x = odd_pos
		print(button.position.x)
		container.add_child(button)
		if i == number_of_buttons - 1:
			submit_button.position.x = (even_pos + 45)
			delete_button.position.x = (odd_pos - 45)
		
