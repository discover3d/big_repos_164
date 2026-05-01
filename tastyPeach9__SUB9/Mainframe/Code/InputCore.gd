#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Switches.
@export var selectionMode: bool

# Buttons.
signal advance_dialogue
signal selection_1_pressed
signal selection_2_pressed
signal selection_3_pressed

# Locator.
@onready var mainframe: Node = get_node("..")


func play_click_sfx():
	mainframe.sfxCore.play_sfx("Click")


func _unhandled_input(event):
	if event is InputEventKey and SaveData.inputMode != "Keyboard":
		print("[input mode] Keyboard")
		SaveData.change_input_mode("Keyboard")
	elif event is InputEventScreenTouch or event is InputEventScreenDrag and SaveData.inputMode != "Touch":
		print("[input mode] Touch")
		SaveData.change_input_mode("Touch")
	elif event is InputEventJoypadButton and SaveData.inputMode != "Gamepad":
		print("[input mode] Gamepad")
		SaveData.change_input_mode("Gamepad")
	if mainframe.mainframeControl.state == "Dialogue":
		if Input.is_action_just_pressed("ui_accept") or Input.is_action_just_released("leftClick"):
			if mainframe.cutsceneCore.dialogueReady:
				play_click_sfx()
				mainframe.cutsceneCore.start_dialogue_timer()
				emit_signal("advance_dialogue")
		elif Input.is_action_just_pressed("ui_cancel"):
			pass


func _on_selection_button_down():
	play_click_sfx()


func _on_selection_button_focus_entered():
	if SaveData.inputMode != "Touch":
		play_click_sfx()


func _on_selection_button_1_pressed():
	if selectionMode:
		selectionMode = false
		emit_signal("selection_1_pressed")


func _on_selection_button_2_pressed():
	if selectionMode:
		selectionMode = false
		emit_signal("selection_2_pressed")


func _on_selection_button_3_pressed():
	if selectionMode:
		selectionMode = false
		emit_signal("selection_3_pressed")
