extends Node

signal is_loaded
signal is_shown
signal reward
var loaded=true

var coin
var key
var energy
var World_time
@onready var adivery: Adivery=$Adivery

var Levels_Strings={
	"1":"سحر خیز باش تا کام",
	"2":"اگر باشی نیستی دیگه"
}
var answers_to_questions={
	"1":["نباش","سحر","خیز"],
	"2":["یک","دو","سه"]
}
var win_condition={}

func _ready():
	pass # Replace with function body.

func _process(delta):
	pass

func show_ad() -> void:
	adivery.show_ad()
	
func get_Level_Strings():
	return Levels_Strings

func set_win_condition(res):
	win_condition=res
	
func get_win_condition():
	return win_condition

func _on_adivery_on_rewarded_ad_loaded(advertisement):
	is_loaded.emit()
	loaded=true


func _on_adivery_on_rewarded_ad_shown(advertisement):
	is_shown.emit()

func _on_adivery_on_rewarded_ad_closed(advertisement, is_rewarded):
	if is_rewarded:
		reward.emit()
	pass # Replace with function body.

func Load_file():
	coin=Memory.get_data("res_in_the_game","coin",coin)
	key=Memory.get_data("res_in_the_game","key",key)
	energy=Memory.get_data("res_in_the_game","energy",energy)
	World_time=Memory.get_data("time","time_string",World_time)
	for i in range(1,3):
		win_condition[str(i)]=Memory.get_data("win_condition",str(i),[])
	if not Memory.get_data("settings","sound_settings",false):
		stop_play()

func start_play():
	$background_audio.play()
	pass

func stop_play():
	$background_audio.stop()
	pass
