#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

class_name Cutscene

# Components.
@export var film: Dictionary
@export var nextSceneType: String
@export var nextScene1: PackedScene
@export var nextScene2: PackedScene
@export var nextScene3: PackedScene

# Switches.
@export var reward: bool

# Locator.
@onready var mainframe: Node = get_node("../..")


func get_reward():
	pass
