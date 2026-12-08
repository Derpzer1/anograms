extends Button
@onready var main_theme = preload("res://Assets/main_theme.tres")
var normal_font = true
@onready var main_font = preload("res://Assets/Sprites/antiquity-print.ttf")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if normal_font:
		main_theme.set_font("font", "Button", ThemeDB.fallback_font)
		main_theme.set_font("font", "Label", ThemeDB.fallback_font)
		main_theme.set_font("font", "OptionButton", ThemeDB.fallback_font)
		normal_font = false
	else:
		main_theme.set_font("font", "Button", main_font)
		main_theme.set_font("font", "Label", main_font)
		main_theme.set_font("font", "OptionButton", main_font)
		normal_font = true
