#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

class_name Ability

# Components.
@export var title: String
@export var description: String
@export var icon: Texture
@export var strengthModifier: int
@export var agilityModifier: int
@export var intelligenceModifier: int
@export var wisdomModifier: int
@export var enduranceModifier: int
@export var chaosGenerated: int
@export var abilityCooldownRaw: int
@export var equipmentCooldownRaw: int
@export var playerCooldownRaw: int

# Switches.
@export var equipmentCooldown: bool
@export var playerCooldown: bool
