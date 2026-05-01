#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Components.
@export var sub9Animator: AnimationPlayer
@export var dialogueAnimator: AnimationPlayer
@export var twoSelectionAnimator: AnimationPlayer
@export var threeSelectionAnimator: AnimationPlayer
@export var shutterAnimator: AnimationPlayer
@export var equipmentDataAnimator: AnimationPlayer

# Locator.
@onready var mainframe: Node = get_node("..")


func play_animation(which: String, what: String):
	print("[play animation] ", which, ":", what)
	if which == "SUB9":
		play_sub9_animation(what)
	elif which == "Equipment Data":
		play_equipment_data_animation(what)
	elif which == "Dialogue":
		play_dialogue_animation(what)
	elif which == "Two Selection":
		play_two_selection_animation(what)
	elif which == "Three Selection":
		play_three_selection_animation(what)


func play_sub9_animation(what: String):
	if mainframe.hudControl.state != "SUB9" and what != "enable" and what != "disable":
		play_animation(mainframe.hudControl.state, "disable")
		await get_tree().create_timer(.6).timeout
		play_animation("SUB9", "enable")
		await get_tree().create_timer(.5).timeout
		mainframe.hudControl.set_state("SUB9")
		play_animation("SUB9", what)
		return
	if what == "enable":
		sub9Animator.play("enable")
		mainframe.hudControl.set_state("SUB9")
	elif what == "disable":
		sub9Animator.play("disable")
	elif what == "dummy":
		return
	else:
		sub9Animator.play(what)


func play_equipment_data_animation(what: String):
	if mainframe.hudControl.state != "Equipment Data" and what != "enable" and what != "disable":
		play_animation(mainframe.hudControl.state, "disable")
		await get_tree().create_timer(.6).timeout
		play_animation("Equipment Data", "enable")
		await get_tree().create_timer(.5).timeout
		mainframe.hudControl.set_state("Equipment Data")
		play_animation("Equipment Data", what)
		return
	if what == "enable":
		equipmentDataAnimator.play("enable")
	elif what == "disable":
		equipmentDataAnimator.play("disable")
	elif what == "dummy":
		return
	else:
		equipmentDataAnimator.play(what)


func play_dialogue_animation(what: String):
	if mainframe.mainframeControl.state != "Dialogue" and what != "enable" and what != "disable":
		play_animation(mainframe.mainframeControl.state, "disable")
		await get_tree().create_timer(.6).timeout
		play_animation("Dialogue", "enable")
		await get_tree().create_timer(.5).timeout
		mainframe.mainframeControl.set_state("Dialogue")
		play_animation("Dialogue", what)
		return
	if what == "enable":
		dialogueAnimator.play("enable")
	elif what == "disable":
		dialogueAnimator.play("disable")
	elif what == "dummy":
		return
	else:
		dialogueAnimator.play(what)


func play_two_selection_animation(what: String):
	if mainframe.mainframeControl.state != "Two Selection" and what != "enable" and what != "disable":
		play_animation(mainframe.mainframeControl.state, "disable")
		await get_tree().create_timer(.6).timeout
		play_animation("Two Selection", "enable")
		await get_tree().create_timer(.5).timeout
		mainframe.mainframeControl.set_state("Two Selection")
		play_animation("Two Selection", what)
		return
	if what == "enable":
		twoSelectionAnimator.play("enable")
	elif what == "disable":
		twoSelectionAnimator.play("disable")
	elif what == "dummy":
		return
	else:
		twoSelectionAnimator.play(what)


func play_three_selection_animation(what: String):
	if mainframe.mainframeControl.state != "Three Selection" and what != "enable" and what != "disable":
		play_animation(mainframe.mainframeControl.state, "disable")
		await get_tree().create_timer(.6).timeout
		play_animation("Three Selection", "enable")
		await get_tree().create_timer(.5).timeout
		mainframe.mainframeControl.set_state("Three Selection")
		play_animation("Three Selection", what)
		return
	if what == "enable":
		threeSelectionAnimator.play("enable")
	elif what == "disable":
		threeSelectionAnimator.play("disable")
	elif what == "dummy":
		return
	else:
		threeSelectionAnimator.play(what)


func _ready():
	play_animation("SUB9", "awaken")


func _on_sub_9_animator_animation_finished(anim_name):
	if anim_name == "awaken":
		var saveFile = FileAccess.file_exists("user://saveData.cfg")
		if saveFile:
			var mthr = mainframe.mother.instantiate()
			mainframe.worldHandle.add_child(mthr)
			sub9Animator.play("sleep")
			shutterAnimator.play("open")
			await get_tree().create_timer(1.5).timeout
			dialogueAnimator.play("enable")
		else:
			var cs001 = mainframe.cutscene001.instantiate()
			mainframe.cutsceneCore.add_child(cs001)
			play_animation("SUB9", "idle")
	elif anim_name != "disable":
		sub9Animator.play("idle")


func _on_equipment_data_animator_animation_finished(_anim_name):
	equipmentDataAnimator.play("idle")


func _on_two_selection_animator_animation_finished(anim_name):
	if anim_name == "enable":
		if SaveData.inputMode == "Keyboard" or SaveData.inputMode == "Gamepad":
			mainframe.mainframeControl.twoSelectionButton1.grab_focus()


func _on_three_selection_animator_animation_finished(anim_name):
	if anim_name == "enable":
		if SaveData.inputMode == "Keyboard" or SaveData.inputMode == "Gamepad":
			mainframe.mainframeControl.threeSelectionButton1.grab_focus()
