#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Components.
@export var tick: AudioStreamPlayer
@export var doublePop: AudioStreamPlayer
@export var echoingBeep: AudioStreamPlayer
@export var beep: AudioStreamPlayer
@export var click: AudioStreamPlayer
@export var seatbeltTone: AudioStreamPlayer
@export var spacebarDown: AudioStreamPlayer
@export var spacebarUp: AudioStreamPlayer


func play_sfx(which: String):
	if which == "Tick":
		tick.play()
	elif which == "Double Pop":
		doublePop.play()
	elif which == "Echoing Beep":
		echoingBeep.play()
	elif which == "Beep":
		beep.play()
	elif which == "Click":
		click.play()
	elif which == "Seatbelt Tone":
		seatbeltTone.play()
	elif which == "Spacebar Down":
		spacebarDown.play()
	elif which == "Spacebar Up":
		spacebarUp.play()
