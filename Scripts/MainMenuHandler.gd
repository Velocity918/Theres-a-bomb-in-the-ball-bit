extends Node
@onready var setting_menu: PanelContainer = $SettingMenu
func _ready() -> void:
	setting_menu.hide()
func _on_play_button_pressed() -> void:
	setting_menu.show()

	


func _on_rounds3_pressed() -> void:
	queue_free()
	get_node("/root/RoundManager").start_new_matchings(3)



func _on_rounds5_pressed() -> void:
	queue_free()
	get_node("/root/RoundManager").start_new_matchings(5)


func _on_rounds7_pressed() -> void:
	queue_free()
	get_node("/root/RoundManager").start_new_matchings(7)


func _on_back_pressed() -> void:
	setting_menu.hide()
