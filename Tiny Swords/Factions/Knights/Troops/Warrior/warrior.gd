
extends CharacterBody2D

@export var id: int

# Ссылка на анимированный спрайт
@onready var animated_sprite: AnimatedSprite2D = %AnimatedSprite2D

## Инициализация солдата
#func initialize(position: Vector2, _id: int, group: String, health: int) -> void:
	#global_position = position
	#id = _id
	#self.group = group
	#self.health = health

# Обновление позиции солдата
#func update_position(new_position: Vector2) -> void:
	#global_position = new_position
#
	## Логика анимации для перемещения
	#if velocity.length() > 0:
		#if !animated_sprite.is_playing() or animated_sprite.animation != "run":
			#animated_sprite.play("run")
		#animated_sprite.flip_h = velocity.x < 0
	#else:
		#if !animated_sprite.is_playing() or animated_sprite.animation != "idle":
			#animated_sprite.play("default")
