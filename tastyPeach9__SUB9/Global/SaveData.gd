#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# System info.
var inputMode: String = "Touch"

# Player info.
@export var returningPlayer: bool
@export var playerAlias: String
var currentAttributes: Dictionary = {
	"Strength": 1,
	"Intelligence": 1,
	"Wisdom": 1,
	"Agility": 1,
	"Endurance": 1
}

# Current equipment.
@export var currentRangedWeapon: PackedScene
@export var currentMeleeWeapon: PackedScene
@export var currentAccessory1: PackedScene
@export var currentAccessory2: PackedScene
@export var currentChaos: int = 0
var currentConsumables: Dictionary = {
	"Shotgun Shells": 0,
	"Molotov Kits": 0,
	"Arrows": 0,
	"Rags": 0,
	"Deathsmell Flowers": 0
}

# Unlocked equipment.
var unlockedRangedWeapons: Dictionary = {
	"Shotgun": false,
	"Ranger's Bow": false,
	"Wanderer's Staff": false
}
var unlockedMeleeWeapons: Dictionary = {
	"Baseball Bat": false,
	"Twin Daggers": false,
	"Tamer's Whip": false
}
var unlockedAccessories: Dictionary = {
	"Paraphernalia": false,
	"Explosives Kit": false,
	"Survival Kit": false,
	"Traveler's Talisman": false,
	"Alchemist's Kit": false,
	"Dusty Grimoire": false
}

# Equipment levels.
var equipmentLevels: Dictionary = {
	"Shotgun": 1,
	"Ranger's Bow": 1,
	"Wanderer's Staff": 1,
	"Baseball Bat": 1,
	"Twin Daggers": 1,
	"Tamer's Whip": 1,
	"Paraphernalia": 1,
	"Explosives Kit": 1,
	"Survival Kit": 1,
	"Traveler's Talisman": 1,
	"Alchemist's Kit": 1,
	"Dusty Grimoire": 1
}


func save_game():
	var saveData: ConfigFile = ConfigFile.new()
	saveData.set_value("System Info", "Input Mode", inputMode)
	saveData.set_value("Player Info", "Returning Player", returningPlayer)
	saveData.set_value("Player Info", "Player Alias", playerAlias)
	saveData.set_value("Player Info", "Current Attributes", currentAttributes)
	saveData.set_value("Current Equipment", "Current Ranged Weapon", currentRangedWeapon)
	saveData.set_value("Current Equipment", "Current Melee Weapon", currentMeleeWeapon)
	saveData.set_value("Current Equipment", "Current Accessory 1", currentAccessory1)
	saveData.set_value("Current Equipment", "Current Accessory 2", currentAccessory2)
	saveData.set_value("Current Equipment", "Current Chaos", currentChaos)
	saveData.set_value("Current Equipment", "Current Consumables", currentConsumables)
	saveData.set_value("Unlocked Equipment", "Unlocked Ranged Weapons", unlockedRangedWeapons)
	saveData.set_value("Unlocked Equipment", "Unlocked Melee Weapons", unlockedMeleeWeapons)
	saveData.set_value("Unlocked Equipment", "Unlocked Accessories", unlockedAccessories)
	saveData.set_value("Equipment Levels", "Equipment Levels", equipmentLevels)
	saveData.save_encrypted_pass("user://saveData.cfg", "hiveMind999")


func load_game():
	var saveData: ConfigFile = ConfigFile.new()
	if saveData.load_encrypted_pass("user://saveData.cfg", "hiveMind999") == OK:
		inputMode = saveData.get_value("System Info", "Input Mode")
		returningPlayer = saveData.get_value("Player Info", "Returning Player")
		playerAlias = saveData.get_value("Player Info", "Player Alias")
		currentAttributes = saveData.get_value("Player Info", "Current Attributes")
		currentRangedWeapon = saveData.get_value("Current Equipment", "Current Ranged Weapon")
		currentMeleeWeapon = saveData.get_value("Current Equipment", "Current Melee Weapon")
		currentAccessory1 = saveData.get_value("Current Equipment", "Current Accessory 1")
		currentAccessory2 = saveData.get_value("Current Equipment", "Current Accessory 2")
		currentChaos = saveData.get_value("Current Equipment", "Current Chaos")
		currentConsumables = saveData.get_value("Current Equipment", "Current Consumables")
		unlockedRangedWeapons = saveData.get_value("Unlocked Equipment", "Unlocked Ranged Weapons")
		unlockedMeleeWeapons = saveData.get_value("Unlocked Equipment", "Unlocked Melee Weapons")
		unlockedAccessories = saveData.get_value("Unlocked Equipment", "Unlocked Accessories")
		equipmentLevels = saveData.get_value("Equipment Levels", "Equipment Levels")


func change_input_mode(which: String):
	if which == "Touch":
		inputMode = "Touch"
	elif which == "Keyboard":
		inputMode = "Keyboard"
	elif which == "Gamepad":
		inputMode = "Gamepad"


func _ready():
	load_game()
