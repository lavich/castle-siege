extends Node

var soldiers: Dictionary = {}

@export var unit: Unit

# Метод для обработки и обновления юнитов
func update_units(units: Array):
	for unit_data in units:
		if unit_data.has("group"):  # Это солдат
			if soldiers.has(unit_data.id):
				var postion: Vector2 = Vector2(unit_data.position.x, unit_data.position.y)
				soldiers[unit_data.id].update_position(postion)
			else:
				_spawn_soldier(unit, unit_data)
		# Добавьте логику для обработки пуль
		# else:
		#     handle_bullet(unit_data)

# Метод для создания солдата на карте
func _spawn_soldier(unit: Unit, unit_data: Dictionary):
	#var soldier_scene = preload("res://Tiny Swords/Factions/Knights/Troops/Warrior/warrior.tscn")
	#var soldier_scene = preload("res://MinifolksHumans/Outline/MiniSpearMan.tscn")
	
	var soldier_instance = unit.scene.instantiate()
	var postion: Vector2 = Vector2(unit_data.position.x, unit_data.position.y)
	soldier_instance.initialize(postion, unit_data.id, unit_data.group, unit_data.health)
	add_child(soldier_instance)
	soldiers[unit_data.id] = soldier_instance
