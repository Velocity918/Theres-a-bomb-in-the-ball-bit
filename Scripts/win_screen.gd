extends Node
@onready var red_loss: TextureRect = $RedLoss
@onready var blue_loss: TextureRect = $BlueLoss
@onready var winner_name: Label = $Winner_name
@onready var win_score: Label = $WIN_score
@onready var setting_menu: PanelContainer = $SettingMenu
@onready var red_win: TextureRect = $RedWin
@onready var blue_win: TextureRect = $BlueWin


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	red_loss.hide()
	blue_loss.hide()
	blue_win.hide()
	red_win.hide()
	setting_menu.hide()
	var winner = get_node("/root/RoundManager").MatchWinner
	var score = get_node("/root/RoundManager").FinalScores
	win_score.text = str(score[0])+" - "+str(score[1])
	if winner == 1:
		winner_name.text = "Player 1 WON!"
		red_loss.show()
		blue_loss.hide()
		blue_win.show()
		red_win.hide()

	elif winner == 2:
		winner_name.text = "Player 2 WON!"
		blue_loss.show()
		red_loss.hide()
		red_win.show()
		blue_win.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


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
