extends Camera2D

var drag_start: Vector2
var is_dragging: bool = false
var initial_zoom: Vector2 = Vector2(1, 1)  # Начальный зум камеры

func _input(event):
	# Обработка перемещения камеры с помощью трекпада (без нажатий кнопок)
	if event is InputEventMouseMotion:
		if is_dragging:
			var drag_offset = drag_start - event.position
			position += drag_offset * zoom  # Двигаем камеру
			drag_start = event.position
		else:
			drag_start = event.position
			is_dragging = true

	# Завершаем перемещение, если мышь перестала двигаться
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		is_dragging = false

	# Обработка зума через тачпад
	elif event is InputEventGesture:
		if event is InputEventPanGesture:
			var zoom_factor = 1.0 - event.delta.y * 0.01  # Чем больше delta.y, тем больше зум
			zoom *= zoom_factor  # Изменяем масштаб камеры
			zoom.x = clamp(zoom.x, 0.5, 3)  # Ограничиваем зум
			zoom.y = clamp(zoom.y, 0.5, 3)
