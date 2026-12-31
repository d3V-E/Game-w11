extends Node2D


const save_path = "user://userdata.save"

var score = 0
var multiplier = 1

var chance = {"one" : 1000,
				"two" : 500,
				"three" : 250}

var chancerng = RandomNumberGenerator.new()

func rollchance():
	chancerng.randomize()
	
	var h = 0
	
	for o in chance:
		h += chance[0]
		
	var x = chancerng.randi_range(0 , h)
	
	for o in chance:
		if x <= chance[o]:
			return o
		x -= chance[o]


signal score_changed
signal multiplier_changed


func save_data():
	var data = {
		"score": score,
		"multiplier" : multiplier
	}
	var file = FileAccess.open(save_path , FileAccess.WRITE)
	file.store_var(data)
	file.close()



func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path , FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			score = data.get("score" , 0)
			multiplier = data.get("multiplier" , 1)
	else:
		save_data()


func _ready():
	load_data()




func _on_autosave_timeout():
	emit_signal("score_changed")
	emit_signal("multiplier_changed")
	save_data()
