#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Ability

class_name BuffAbility

# Components.
@export var buffWhich: String
@export var buffDuration: int
@export var whichCost: String
@export var costAmount: int

# Switches.
@export var cost: bool
