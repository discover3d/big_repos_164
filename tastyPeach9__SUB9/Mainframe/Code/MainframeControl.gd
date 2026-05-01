#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Control

# Components.
@export var largeText: Label
@export var dialogueBox: TextureRect
@export var speakerName: Label
@export var dialogueText: RichTextLabel
@export var dialogueTimer: Timer
@export var selectionDescription: RichTextLabel
@export var twoSelectionText1: Label
@export var twoSelectionButton1: Button
@export var twoSelectionText2: Label
@export var twoSelectionButton2: Button
@export var threeSelectionText1: Label
@export var threeSelectionButton1: Button
@export var threeSelectionText2: Label
@export var threeSelectionButton2: Button
@export var threeSelectionText3: Label
@export var threeSelectionButton3: Button
var state: String

# Locator.
@onready var mainframe: Node = get_node("../..")


func set_state(what: String):
	print("[mainframeControl state] ", what)
	state = what


func set_dialogue(who: String, what: String):
	speakerName.text = who
	dialogueText.text = what
