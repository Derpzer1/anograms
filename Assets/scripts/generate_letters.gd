extends Node
var max_length = LoadWordlist.max_word_length
var letter_groups = {}
signal letters_chosen(letters: String)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func generate_letter_group() -> String:
	for word in LoadWordlist.word_dict:
		if word.length() == max_length:
			var chars = word.split()
			chars.sort()
			var sorted_word = "".join(chars)
			letter_groups[sorted_word] = letter_groups.get(sorted_word, 0) + 1
	var letter_group_keys = letter_groups.keys()
	letter_group_keys.sort_custom(sort_keys)
	var sorted_letter_groups = {}
	for letter_group_key in letter_group_keys:
		sorted_letter_groups[letter_group_key] = true
	var count = 20
	var top_letter_groups: Array
	for sorted_letter_group in sorted_letter_groups:
		top_letter_groups.append(sorted_letter_group)
		count -= 1
		if count < 0:
			var final_chosen_letters = top_letter_groups.pick_random()
			print(final_chosen_letters)
			return final_chosen_letters
	return "null"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func sort_keys(a, b):
	if letter_groups.get(a) > letter_groups.get(b):
		return true
	return false
	
func emit_letters():
	letters_chosen.emit(generate_letter_group())
	pass
