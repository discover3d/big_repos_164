#	Written by tastyPeach
#	for the game,
#	SUB9.

extends BuffAbility

class_name ConsumableBuffAbility

# Components.
var abilityType: String = "Consumable"
@export var currentAmmunition: int
@export var ammunitionType: String


func check_ammo():
	currentAmmunition = SaveData.currentConsumables[ammunitionType]
