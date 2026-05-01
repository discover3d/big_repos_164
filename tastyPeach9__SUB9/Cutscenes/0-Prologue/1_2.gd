#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Cutscene

# Equipment.
@export var rangersBow: PackedScene
@export var twinDaggers: PackedScene
@export var survivalKit: PackedScene
@export var travelersTalisman: PackedScene

# Dialogue.
var dialogueSpeakers: Array = [
	"SUB9"
]
var dialogueText: Array = [
	"I'm sure they won't...",
	"Based on your decision, you've unlocked the following starting equipment:",
	"Ranger's Bow (Ranged Weapon):
		[Snipe (Consumes Arrows)] Deals piercing damage, with a chance to inflict bleed.",
	"Twin Daggers (Melee Weapon):
		[Double-Slash (Cooldown)] Deals slashing damage, with a chance to inflict bleed.",
	"Survival Kit (Accessory):
		[Bandage (Consumes Rags)] A simple make-shift bandage. Stops bleeding.",
	"Traveler's Talisman (Accessory):
		[Ember (Consumes Chaos)] The talisman glows with warmth. Cures frozen effect.",
	"Your starting attributes are as follows:",
	"Strength: 1
		Intelligence: 2
		Wisdom: 1",
	"Agility: 3
		Endurance: 2",
	"Don't worry if you're not satisfied with any of this. You'll be able to change everything about yourself soon enough.",
	"For now though, I need you to choose an alias. Don't think too hard about it."
]


func _ready():
	SaveData.currentAttributes["Agility"] += 2
	SaveData.currentAttributes["Intelligence"] += 1
	SaveData.currentAttributes["Endurance"] += 1
	SaveData.unlockedRangedWeapons["Ranger's Bow"] = true
	SaveData.unlockedMeleeWeapons["Twin Daggers"] = true
	SaveData.unlockedAccessories["Survival Kit"] = true
	SaveData.unlockedAccessories["Traveler's Talisman"] = true
	SaveData.currentConsumables["Arrows"] += 50
	SaveData.currentConsumables["Rags"] += 5
	SaveData.currentRangedWeapon = rangersBow
	SaveData.currentMeleeWeapon = twinDaggers
	SaveData.currentAccessory1 = survivalKit
	SaveData.currentAccessory2 = travelersTalisman
	mainframe.refresh_ranged_weapon()
	mainframe.refresh_melee_weapon()
	mainframe.refresh_accessory_1()
	mainframe.refresh_accessory_2()
