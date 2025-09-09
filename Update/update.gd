extends Node
class_name update


const path="user://data.cfg"

static var file:ConfigFile




func _ready():
	update_manual_save_file()
	#print(Time.get_datetime_string_from_system())
	#print(Time.get_datetime_dict_from_system()["year"])
	pass
	
static func save_file():
	var res_in_the_game={"coin":22,"key":3,"energy":3}
	var win_condition={
	"1":[false,true,2],
	"2":[false,false,2]
	}
	if not Memory.get_data("res_in_the_game","exists",false):
		Memory.set_data("res_in_the_game","exists",true)
		for i in res_in_the_game:
			Memory.set_data("res_in_the_game",i,res_in_the_game[i])
		for i in win_condition:
			Memory.set_data("win_condition",i,win_condition[i])
		Memory.set_data("time","time_string","1970-01-01T00:00:00")
		Memory.set_data("settings","sound_settings",false)
		
		
func update_manual_save_file():
	var res_in_the_game={"coin":22,"key":3,"energy":3}
	var win_condition={
	"1":[false,true,2],
	"2":[false,false,2]
	}
	var attempt
	Memory.set_data("res_in_the_game","exists",true)
	for i in res_in_the_game:
		Memory.set_data("res_in_the_game",i,res_in_the_game[i])
	for i in win_condition:
		Memory.set_data("win_condition",i,win_condition[i])
	Memory.set_data("time","time_string","1970-01-01T00:00:00")
	Memory.set_data("settings","sound_settings",false)
