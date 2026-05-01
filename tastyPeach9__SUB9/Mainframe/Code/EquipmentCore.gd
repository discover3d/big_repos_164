#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Components.
var equipmentDictionary: Dictionary
@export var rangedWeaponHandle: Node
@export var meleeWeaponHandle: Node
@export var accessory1Handle: Node
@export var accessory2Handle: Node

# Equipment.
@export var baseballBat: PackedScene
@export var explosivesKit: PackedScene
@export var paraphernalia: PackedScene
@export var shotgun: PackedScene


func _ready():
	equipmentDictionary = {
		"Baseball Bat": baseballBat,
		"Explosives Kit": explosivesKit,
		"Shotgun": shotgun,
		"Paraphernalia": paraphernalia,
	}
