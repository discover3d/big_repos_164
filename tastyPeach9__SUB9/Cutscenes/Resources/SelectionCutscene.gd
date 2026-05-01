#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Cutscene

class_name SelectionCutscene

# Components.
@export var selectionDescription: String
@export var selection1: String
@export var selection2: String
@export var selection3: String
@export var option1: String
@export var option2: String
@export var option3: String
@export var confirmationText: String
@export var confirmationPrompt1: String
@export var confirmationPrompt2: String
var answer: String

# Switches.
@export var sceneSplit: bool
@export var confirmationMode: bool
@export var confirmTextAuto: bool
var confirmationNext: bool


func inspect_next_scene():
	if sceneSplit:
		if answer == option1:
			play_next_scene(nextScene1)
		elif answer == option2:
			play_next_scene(nextScene2)
		elif answer == option3:
			play_next_scene(nextScene3)
		else:
			print("Something's up with your answer...")
	else:
		play_next_scene(nextScene1)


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


func set_selection_data():
	mainframe.mainframeControl.selectionDescription.text = selectionDescription
	mainframe.mainframeControl.twoSelectionText1.text = selection1
	mainframe.mainframeControl.threeSelectionText1.text = selection1
	mainframe.mainframeControl.twoSelectionText2.text = selection2
	mainframe.mainframeControl.threeSelectionText2.text = selection2
	mainframe.mainframeControl.threeSelectionText3.text = selection3


func set_confirm_data():
	mainframe.mainframeControl.selectionDescription.text = confirmationText
	mainframe.mainframeControl.twoSelectionText1.text = confirmationPrompt1
	mainframe.mainframeControl.twoSelectionText2.text = confirmationPrompt2


func generate_confirmation_text():
	if confirmTextAuto:
		confirmationText = "You have selected [color=#a6e3a1]" + answer + "[/color]. Are you sure?"


func connect_to_canvas_control():
	mainframe.inputCore.connect("advance_dialogue", _on_advance_dialogue)
	mainframe.inputCore.connect("selection_1_pressed", _on_selection_1_pressed)
	mainframe.inputCore.connect("selection_2_pressed", _on_selection_2_pressed)
	mainframe.inputCore.connect("selection_3_pressed", _on_selection_3_pressed)


func disconnect_from_canvas_control():
	mainframe.inputCore.disconnect("advance_dialogue", _on_advance_dialogue)
	mainframe.inputCore.disconnect("selection_1_pressed", _on_selection_1_pressed)
	mainframe.inputCore.disconnect("selection_2_pressed", _on_selection_2_pressed)
	mainframe.inputCore.disconnect("selection_3_pressed", _on_selection_3_pressed)


func _on_advance_dialogue():
	mainframe.cutsceneCore.counter_up()
	mainframe.cutsceneCore.play_film()


func _on_selection_1_pressed():
	if confirmationMode and ! confirmationNext:
		var currentMainframe = mainframe.mainframeControl.state
		var currentScene: Dictionary = film[str(mainframe.cutsceneCore.counter)]
		var currentSubject: String = currentScene["Subject"]
		confirmationNext = true
		answer = option1
		generate_confirmation_text()
		mainframe.animatorCore.play_animation("Two Selection", "dummy")
		await get_tree().create_timer(.5).timeout
		set_confirm_data()
	elif confirmationMode and confirmationNext:
		confirmationNext = false
		inspect_next_scene()
	elif ! confirmationMode:
		answer = option1
		inspect_next_scene()


func _on_selection_2_pressed():
	if confirmationMode and ! confirmationNext:
		var currentBottom = mainframe.mainframeControl.state
		var currentScene: Dictionary = film[str(mainframe.cutsceneCore.counter)]
		var currentSubject: String = currentScene["Subject"]
		confirmationNext = true
		answer = option2
		generate_confirmation_text()
		mainframe.animatorCore.play_animation("Two Selection", "dummy")
		await get_tree().create_timer(.5).timeout
		set_confirm_data()
	elif confirmationMode and confirmationNext:
		confirmationNext = false
		mainframe.cutsceneCore.counter_down()
		mainframe.cutsceneCore.play_film()
		await get_tree().create_timer(.5).timeout
		set_selection_data()
	elif ! confirmationMode:
		answer = option2
		inspect_next_scene()


func _on_selection_3_pressed():
	if confirmationMode and ! confirmationNext:
		var currentBottom = mainframe.mainframeControl.state
		var currentScene: Dictionary = film[str(mainframe.cutsceneCore.counter)]
		var currentSubject: String = currentScene["Subject"]
		confirmationNext = true
		answer = option3
		generate_confirmation_text()
		mainframe.animatorCore.play_animation("Two Selection", "dummy")
		await get_tree().create_timer(.5).timeout
		set_confirm_data()
	elif ! confirmationMode:
		answer = option3
		inspect_next_scene()
