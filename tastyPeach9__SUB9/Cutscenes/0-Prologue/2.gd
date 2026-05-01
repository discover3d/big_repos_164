#	Written by tastyPeach
#	for the game,
#	SUB9.

extends SelectionCutscene


func get_reward():
	if answer == "tastyApple":
		SaveData.playerAlias = "tastyApple"
	elif answer == "tastyBanana":
		SaveData.playerAlias = "tastyBanana"
	elif answer == "tastyPear":
		SaveData.playerAlias = "tastyPear"


func _ready():
	film = {
		"1": {"Location": "HUD", "Subject": "SUB9", "Contents": "idle"},
		"2": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Okay, I have one last decision for you to make."},
		"3": {"Location": "HUD", "Subject": "SUB9", "Contents": "anxious"},
		"4": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Just... don't think too hard about it, okay?"},
		"5": {"Location": "HUD", "Subject": "SUB9", "Contents": "idle"},
		"6": {"Location": "Mainframe", "Subject": "Three Selection", "Contents": "dummy"},
		
	}
	connect_to_canvas_control()
	set_selection_data()
	mainframe.cutsceneCore.feed_film(film)
