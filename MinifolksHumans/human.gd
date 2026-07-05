
extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = %AnimatedSprite2D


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
