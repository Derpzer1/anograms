extends Label
@export var word_checker: Node
var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = str(score)
	word_checker.score_change.connect(add_score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func add_score(score_added: int) -> void:
	score += score_added
	LoadWordlist.total_score = score
	text = str(score)
