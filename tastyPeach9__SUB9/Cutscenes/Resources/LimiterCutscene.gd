extends Cutscene

class_name LimiterCutscene

# Components
@export var limiter: int


func play_next_scene(which: PackedScene):
	get_reward()
	if nextSceneType == "Cutscene":
		var nxt = which.instantiate()
		mainframe.cutsceneCore.add_child(nxt)
	elif nextSceneType == "World":
		var nxt = which.instantiate()
		mainframe.worldHandle.add_child(nxt)
	disconnect_from_canvas_control()
	queue_free()


func connect_to_canvas_control():
	mainframe.inputCore.connect("advance_dialogue", _on_advance_dialogue)


func disconnect_from_canvas_control():
	mainframe.inputCore.disconnect("advance_dialogue", _on_advance_dialogue)


func _on_advance_dialogue():
	if mainframe.cutsceneCore.counter >= limiter:
		play_next_scene(nextScene1)
	else:
		mainframe.cutsceneCore.counter_up()
		mainframe.cutsceneCore.play_film()
