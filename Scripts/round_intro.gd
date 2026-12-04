extends CanvasLayer
@onready var overlay: ColorRect = $ColorRect
@onready var round_display: Label = $ROUNDDISPLAY
func show_round(round_number: int, total_round: int):

	if round_number+1 == total_round:
		round_display.text = "ROUND " + str(round_number + 1)+"\nFINAL ROUND"
	else:
		round_display.text = "ROUND " + str(round_number + 1)

	visible = true
	overlay.color.a = 0
	round_display.scale = Vector2.ZERO
	round_display.modulate.a = 1

	var tween = create_tween()
	tween.tween_property(overlay, "color:a", 0.6, 0.3)
	tween.parallel().tween_property(
		round_display, "scale", Vector2.ONE, 0.5
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	await get_tree().create_timer(1.5).timeout

	var fade = create_tween()
	fade.tween_property(overlay, "color:a", 0.0, 0.3)
	fade.parallel().tween_property(round_display, "modulate:a", 0.0, 0.3)

	await fade.finished
	visible = false
