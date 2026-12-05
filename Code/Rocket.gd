extends Area2D # Код для срабатывания ракеты

# Переменые значение которых можно поменять через инспеторе
export(String, MULTILINE) var question_text = "Введите пароль от ракеты" # Вопрос 
export var correct_answer = "меркурий" # Правильный ответ
export(String, FILE, "*.tscn") var next_level_path = "" # Путь к другому уровню
onready var panel = $CanvasLayer/Panel # Окно викторины
onready var label = $CanvasLayer/Panel/Label # Вопрос на панели
onready var line_edit = $CanvasLayer/Panel/LineEdit # Поле для ответа

func _ready(): # Запукается один раз при старте
		label.text = question_text # Записывает в окно текст из инспектора
		panel.visible = false # Скрываем окно викторины 

func _on_Rocket_body_entered(body): # Срабатывает когда машина сталкивается с ракетой
		if body.is_in_group("player"): # Проверяем точно это машина
				panel.visible = true # Показываем окно
				line_edit.text = "" # Очищаем текст в поле ввода
				line_edit.grab_focus() # Ставим курсор сразу чтобы писать
				get_tree().paused = true # Ставим паузу

func _on_LineEdit_text_entered(new_text): # Срабатывает при нажатии enter
		var user_answer = new_text.strip_edges().to_lower() # Убираем лишние пробелы и делаем маленькими буквами ответ игрока
		var right_answer = correct_answer.strip_edges().to_lower() # Делаем тоже самое с правильным ответом в инспекторе
		get_tree().paused = false # Убираем паузу
		if user_answer == right_answer: # Если ответил верно
				if next_level_path != "": # Проверям путь к следующиму уровню
						get_tree().change_scene(next_level_path) # Загружаем следующий уровень
				else: # Если путь не указан 
						panel.visible = false # Убираем просто окно
		else: # Если ответил не верно
				get_tree().reload_current_scene() # Перезапускаем уровень


