extends Node2D

var output: String
@onready var output_label: Label = $"Container/Output Label"
@onready var line_edit: LineEdit = $Container/LineEdit

func _on_line_edit_text_submitted(new_text: String) -> void:
	var sentence = new_text.split(' ');
	for word in sentence:
		output += translateToPigLatin(word)
	
	output_label.text = output
	output = ""
	line_edit.clear()

func translateToPigLatin(word: String) -> String:
	var withoutfirst = word.right(word.length() - 1)
	var first = word.left(1)
	var final = withoutfirst + first + "ay"
	return final + " "
