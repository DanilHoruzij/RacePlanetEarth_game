extends Node2D # Скрипт для 2д сцены уровня


export var level_gravity: float = 37.0 # Значение гравитации уровня, выводим панель чтобы настраивать)

func _ready() -> void: # Запуск функции один раз при старте
	var space = get_world_2d().space # находим пространство текущего уровня
	Physics2DServer.area_set_param(space, Physics2DServer.AREA_PARAM_GRAVITY, level_gravity)
# Ставим другую гравитацию на текущий уровень
