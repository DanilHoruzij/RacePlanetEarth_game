extends Area2D

export(String, MULTILINE) var question_text = "Введите пароль от ракеты"
export var correct_answer = "меркурий"
export(String, FILE, "*.tscn") var next_level_path = ""
onready var panel = $CanvasLayer/Panel
onready var label = $CanvasLayer/Panel/Label
onready var line_edit = $CanvasLayer/Panel/LineEdit

func _ready():
		label.text = question_text
		panel.visible = false

func _on_Rocket_body_entered(body):
		if body.is_in_group("player"):
				panel.visible = true
				line_edit.text = ""
				line_edit.grab_focus()
				get_tree().paused = true

func _on_LineEdit_text_entered(new_text):
		var user_answer = new_text.strip_edges().to_lower()
		var right_answer = correct_answer.strip_edges().to_lower()
		get_tree().paused = false
		if user_answer == right_answer:
				if next_level_path != "":
						get_tree().change_scene(next_level_path)
				else:
						panel.visible = false
		else:
				get_tree().reload_current_scene()


