extends Label
@onready var score = LoadWordlist.total_score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = str(score)
	print(text)
	print(visible)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
