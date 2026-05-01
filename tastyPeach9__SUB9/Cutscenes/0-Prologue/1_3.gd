#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Cutscene

# Equipment.
@export var wanderersStaff: PackedScene
@export var tamersWhip: PackedScene
@export var alchemistsKit: PackedScene
@export var dustyGrimoire: PackedScene

# Dialogue.
var dialogueSpeakers: Array = [
	"SUB9"
]
var dialogueText: Array = [
	"Hope you've got the brains for it.",
	"Based on your decision, you've unlocked the following starting equipment:",
	"Wanderer's Staff (Ranged Weapon):
		[Bolt (Consumes Chaos)] Deals shock damage, with a chance to stun.",
	"Tamer's Whip (Melee Weapon):
		[Crack! (Cooldown)] Deals slashing damage, with a chance to debuff strength.",
	"Alchemist's Kit (Accessory):
		[Poison Gas Bomb (Consumes Deathsmell Flowers)] Guaranteed to poison whatever it's thrown towards (provided it isn't immune).",
	"Dusty Grimoire (Accessory):
		[Healing Prayer (Consumes Chaos)] Pray to your god. Heals for a small amount.",
	"Your starting attributes are as follows:",
	"Strength: 1
		Intelligence: 2
		Wisdom: 3",
	"Agility: 2
		Endurance: 1",
	"Don't worry if you're not satisfied with any of this. You'll be able to change everything about yourself soon enough.",
	"For now though, I need you to choose an alias. Don't think too hard about it."
]


func _ready():
	SaveData.currentAttributes["Wisdom"] += 2
	SaveData.currentAttributes["Intelligence"] += 1
	SaveData.currentAttributes["Agility"] += 1
	SaveData.unlockedRangedWeapons["Wanderer's Staff"] = true
	SaveData.unlockedMeleeWeapons["Tamer's Whip"] = true
	SaveData.unlockedAccessories["Alchemist's Kit"] = true
	SaveData.unlockedAccessories["Dusty Gimoire"] = true
	SaveData.currentConsumables["Deathsmell Flowers"] += 5
	SaveData.currentRangedWeapon = wanderersStaff
	SaveData.currentMeleeWeapon = tamersWhip
	SaveData.currentAccessory1 = alchemistsKit
	SaveData.currentAccessory2 = dustyGrimoire
	mainframe.refresh_ranged_weapon()
	mainframe.refresh_melee_weapon()
	mainframe.refresh_accessory_1()
	mainframe.refresh_accessory_2()
