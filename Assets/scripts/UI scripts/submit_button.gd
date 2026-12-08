extends Button
signal word_received(word: String)
@export var word_display: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(on_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func on_button_pressed() -> void:
	word_received.emit(word_display.text)
