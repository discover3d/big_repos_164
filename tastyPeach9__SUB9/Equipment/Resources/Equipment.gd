#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

class_name Equipment

# Components.
@export var title: String
@export var icon: Texture
@export var description: String
@export var currentLevel: int = 1
@export var abilityL1: Ability
@export var abilityL1Icon: Texture
@export var abilityL2: Ability
@export var abilityL2Icon: Texture
@export var abilityL3: Ability
@export var abilityL3Icon: Texture

# Switches.
@export var abilityL1Enabled: bool
@export var abilityL2Enabled: bool
@export var abilityL3Enabled: bool


func check_level() -> int:
	currentLevel = SaveData.equipmentLevels[title]
	if currentLevel == 3:
		abilityL1Enabled = true
		abilityL2Enabled = true
		abilityL3Enabled = true
	elif currentLevel == 2:
		abilityL1Enabled = true
		abilityL2Enabled = true
	elif currentLevel == 1:
		abilityL1Enabled = true
	else:
		print("Something's off here...")
	return currentLevel
