#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Components.
@export var dialogueTimer: Timer
var film: Dictionary
var counter: int = 0
var currentSpeaker: String
var currentDialogue: String

# Switches.
var dialogueReady: bool

# Locator.
@onready var mainframe: Node = get_node("..")


func feed_film(which: Dictionary):
	counter = 1
	film = which
	play_film()


func play_film():
	var scene: Dictionary = film[str(counter)]
	var location: String = scene["Location"]
	var subject: String = scene["Subject"]
	var contents: String = scene["Contents"]
	print("[play film] ", counter, ":", location, ":", subject, ":", contents)
	if location == "HUD":
		hud_film(subject, contents)
	elif location == "Mainframe":
		mainframe_film(subject, contents)
	elif location == "Dialogue Update":
		dialogue_update_film(subject, contents)


func hud_film(which: String, what: String):
	if which == "SUB9":
		sub9_film(what)
		counter_up()
		play_film()
	elif which == "Equipment Data":
		equipment_data_film(what)
		counter_up()
		play_film()
	elif which == "World":
		world_film(what)
	elif which == "Battle":
		battle_film(what)


func mainframe_film(which: String, what: String):
	if which == "Traveler":
		traveler_film(what)
	elif which == "Dialogue":
		dialogue_film(what)
	elif which == "Three Selection":
		three_selection_film(what)
	elif which == "Two Selection":
		two_selection_film(what)


func dialogue_update_film(which: String, what: String):
	mainframe.mainframeControl.set_dialogue(which, what)
	mainframe.animatorCore.play_animation("Dialogue", "dummy")


func sub9_film(what: String):
	mainframe.animatorCore.play_animation("SUB9", what)


func equipment_data_film(what: String):
	var equipmentData = mainframe.equipmentCore.equipmentDictionary[what]
	var equipData = equipmentData.instantiate()
	mainframe.hudControl.set_equipment_data(equipData)
	mainframe.animatorCore.play_animation("Equipment Data", "dummy")


func world_film(what: String):
	pass


func battle_film(what: String):
	pass


func traveler_film(what: String):
	pass


func dialogue_film(what: String):
	pass


func three_selection_film(what: String):
	mainframe.animatorCore.play_animation("Three Selection", what)


func two_selection_film(what: String):
	mainframe.animatorCore.play_animation("Two Selection", what)


func counter_up():
	counter += 1


func counter_down():
	counter -= 1


func start_dialogue_timer():
	dialogueReady = false
	if dialogueTimer.is_stopped():
		dialogueTimer.start()


func _on_dialogue_timer_timeout():
	dialogueReady = true
