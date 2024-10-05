
extends CharacterBody2D

var soldier_id: int
var group: String
var health: int

# Ссылка на анимированный спрайт
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# Инициализация солдата
func initialize(position: Vector2, id: int, group: String, health: int) -> void:
	global_position = position
	soldier_id = id
	self.group = group
	self.health = health

# Обновление позиции солдата
func update_position(new_position: Vector2) -> void:
	global_position = new_position

	# Логика анимации для перемещения
	if velocity.length() > 0:
		if !animated_sprite.is_playing() or animated_sprite.animation != "walk":
			animated_sprite.play("walk")
		animated_sprite.flip_h = velocity.x < 0
	else:
		if !animated_sprite.is_playing() or animated_sprite.animation != "idle":
			animated_sprite.play("idle")

#extends CharacterBody2D
#
## Переменная для цели позиции
#var target_position: Vector2
#var is_attacking: bool = false
#var attack_in_progress: bool = false
#
## Ссылка на анимированный спрайт
#@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
#
## Задать новые параметры скорости и позиции
#func set_movement_params(new_velocity: Vector2, new_position: Vector2, attack: bool) -> void:
	#if attack and not attack_in_progress:
		#is_attacking = true
		#attack_in_progress = true
		#animated_sprite.play("attack")
	#velocity = new_velocity
	#target_position = new_position
#
## Обновляем состояние анимации
#func update_animation() -> void:
	#if is_attacking:
		## Когда атака в процессе, только анимация атаки должна играть
		#return
	#elif velocity.length() > 0:
		#if !animated_sprite.is_playing() or animated_sprite.animation != "walk":
			#animated_sprite.play("walk")
		## Зеркальное отражение спрайта при движении влево
		#animated_sprite.flip_h = velocity.x < 0
	#else:
		#if !animated_sprite.is_playing() or animated_sprite.animation != "idle":
			#animated_sprite.play("idle")
#
## Отслеживаем завершение анимации удара
#func _on_AnimatedSprite2D_animation_finished() -> void:
	#if animated_sprite.animation == "attack":
		#is_attacking = false
		#attack_in_progress = false
#
## Движение персонажа
#func _physics_process(delta: float) -> void:
	#if not is_attacking:
		#if global_position.distance_to(target_position) > 1: # проверка на небольшое расстояние
			## Двигаем персонажа
			#var direction = (target_position - global_position).normalized()
			#move_and_slide()
#
	#update_animation()
#
#
#func _on_animated_sprite_2d_animation_finished() -> void:
	#pass # Replace with function body.
