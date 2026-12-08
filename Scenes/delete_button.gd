extends Button
@export var word_display: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(on_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_button_pressed() -> void:
	var current_text = word_display.text
	var text_arr = current_text.split("")
	text_arr.remove_at(text_arr.size() - 1)
	print("".join(text_arr))
	word_display.text = "".join(text_arr)
