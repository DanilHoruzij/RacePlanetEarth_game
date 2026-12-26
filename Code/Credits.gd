extends Control # Указываем, что скрипт упровляет титрами


export var scroll_speed: float = 50 # Скорость движения титров вверх в пикселях за секунду

export var stop_y: float = -480 # Высота на которой титры остановятся

# Путь к уровню на который перезапустимся
export (String, FILE, "*.tscn") var restart_scene_path: = "res://Levels/Level1.tscn"

# Функция которая сработывает на каждом кадре игры
func _process(delta):
	if $Label.rect_position.y > stop_y: # Двигаем вверх титры пока их кординаты больше остановки 
		$Label.rect_position.y -= scroll_speed * delta # умножаем на dtlta, чтобы на любых кадрах титры ехали плавно
	
	# Проверяем нажатали R
	if Input.is_action_just_pressed("restart"):
		if restart_scene_path != "": # Проверяем путь к уровню на который вернемся
			var _err = get_tree().change_scene(restart_scene_path) # Переключаем на первый уровень
	

