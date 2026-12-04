extends Button

var tween: Tween

func _ready():
	pivot_offset = size / 2

	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	pressed.connect(_on_pressed)


func _on_mouse_entered():
	animate_button(Vector2(1.12, 1.12))


func _on_mouse_exited():
	animate_button(Vector2(1.0, 1.0))


func _on_pressed():
	animate_button(Vector2(0.9, 0.9))


func animate_button(target_scale: Vector2):
	if tween and tween.is_running():
		tween.kill()

	tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", target_scale, 0.15)
