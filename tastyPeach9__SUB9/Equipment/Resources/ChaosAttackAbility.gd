#	Written by tastyPeach
#	for the game,
#	SUB9.

extends AttackAbility

class_name ChaosAttackAbility

# Components.
var abilityType: String = "Chaos"
@export var currentChaos: int
@export var chaosCost: int


func check_chaos():
	currentChaos = SaveData.currentChaos
