#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Control

# Components.
@export var hudTitleIcon: Sprite2D
@export var hudDescription: RichTextLabel
@export var hudStrengthValue: Label
@export var hudAgilityValue: Label
@export var hudIntelligenceValue: Label
@export var hudWisdomValue: Label
@export var hudEnduranceValue: Label
@export var pointerL1: TextureRect
@export var pointerL2: TextureRect
@export var pointerL3: TextureRect
@export var pointerL4: TextureRect
@export var abilityBarL1: Sprite2D
@export var abilityBarL2: Sprite2D
@export var abilityBarL3: Sprite2D
@export var abilityBarL4: Sprite2D
var state: String = "SUB9"

# Textures.
@export var pointerCooldown: Texture
@export var pointerConsumable: Texture
@export var pointerChaos: Texture


func set_equipment_data(which):
	var strTotal: int = 0
	var agiTotal: int = 0
	var intTotal: int = 0
	var wisTotal: int = 0
	var endTotal: int = 0
	var totalModi: int
	var strAve: int
	var agiAve: int
	var intAve: int
	var wisAve: int
	var endAve: int
	strTotal += which.abilityL1.strengthModifier
	strTotal += which.abilityL2.strengthModifier
	strTotal += which.abilityL3.strengthModifier
	agiTotal += which.abilityL1.agilityModifier
	agiTotal += which.abilityL2.agilityModifier
	agiTotal += which.abilityL3.agilityModifier
	intTotal += which.abilityL1.intelligenceModifier
	intTotal += which.abilityL2.intelligenceModifier
	intTotal += which.abilityL3.intelligenceModifier
	wisTotal += which.abilityL1.wisdomModifier
	wisTotal += which.abilityL2.wisdomModifier
	wisTotal += which.abilityL3.wisdomModifier
	endTotal += which.abilityL1.enduranceModifier
	endTotal += which.abilityL2.enduranceModifier
	endTotal += which.abilityL3.enduranceModifier
	totalModi = strTotal + agiTotal + intTotal + wisTotal + endTotal
	var strAveRaw: float = (float(strTotal) / float(totalModi)) * 100
	var agiAveRaw: float = (float(agiTotal) / float(totalModi)) * 100
	var intAveRaw: float = (float(intTotal) / float(totalModi)) * 100
	var wisAveRaw: float = (float(wisTotal) / float(totalModi)) * 100
	var endAveRaw: float = (float(endTotal) / float(totalModi)) * 100
	strAve = round(strAveRaw)
	agiAve = round(agiAveRaw)
	intAve = round(intAveRaw)
	wisAve = round(wisAveRaw)
	endAve = round(endAveRaw)
	hudTitleIcon.texture = which.icon
	hudDescription.text = which.description
	hudStrengthValue.text = str(strAve)
	hudAgilityValue.text = str(agiAve)
	hudIntelligenceValue.text = str(intAve)
	hudWisdomValue.text = str(wisAve)
	hudEnduranceValue.text = str(endAve)
	var eqLevel: int = which.check_level()
	if eqLevel >= 1:
		abilityBarL1.icon.texture = which.abilityL1.icon
		abilityBarL1.description.text = which.abilityL1.description
		abilityBarL1.strengthModifier.text = str(which.abilityL1.strengthModifier)
		abilityBarL1.agilityModifier.text = str(which.abilityL1.agilityModifier)
		abilityBarL1.intelligenceModifier.text = str(which.abilityL1.intelligenceModifier)
		abilityBarL1.wisdomModifier.text = str(which.abilityL1.wisdomModifier)
		abilityBarL1.enduranceModifier.text = str(which.abilityL1.enduranceModifier)
	if eqLevel >= 2:
		abilityBarL2.icon.texture = which.abilityL2.icon
		abilityBarL2.description.text = which.abilityL2.description
		abilityBarL2.strengthModifier.text = str(which.abilityL2.strengthModifier)
		abilityBarL2.agilityModifier.text = str(which.abilityL2.agilityModifier)
		abilityBarL2.intelligenceModifier.text = str(which.abilityL2.intelligenceModifier)
		abilityBarL2.wisdomModifier.text = str(which.abilityL2.wisdomModifier)
		abilityBarL2.enduranceModifier.text = str(which.abilityL2.enduranceModifier)
	if eqLevel == 3:
		abilityBarL3.icon.texture = which.abilityL3.icon
		abilityBarL3.description.text = which.abilityL3.description
		abilityBarL3.strengthModifier.text = str(which.abilityL3.strengthModifier)
		abilityBarL3.agilityModifier.text = str(which.abilityL3.agilityModifier)
		abilityBarL3.intelligenceModifier.text = str(which.abilityL3.intelligenceModifier)
		abilityBarL3.wisdomModifier.text = str(which.abilityL3.wisdomModifier)
		abilityBarL3.enduranceModifier.text = str(which.abilityL3.enduranceModifier)
		abilityBarL3.icon.texture = which.abilityL3.icon
	if which.abilityL1.abilityType == "Cooldown":
		pointerL1.texture = pointerCooldown
	elif which.abilityL1.abilityType == "Consumable":
		pointerL1.texture = pointerConsumable
	elif which.abilityL1.abilityType == "Chaos":
		pointerL1.texture = pointerChaos
	if which.abilityL2.abilityType == "Cooldown":
		pointerL2.texture = pointerCooldown
	elif which.abilityL2.abilityType == "Consumable":
		pointerL2.texture = pointerConsumable
	elif which.abilityL2.abilityType == "Chaos":
		pointerL2.texture = pointerChaos
	if which.abilityL3.abilityType == "Cooldown":
		pointerL3.texture = pointerCooldown
	elif which.abilityL3.abilityType == "Consumable":
		pointerL3.texture = pointerConsumable
	elif which.abilityL3.abilityType == "Chaos":
		pointerL3.texture = pointerChaos


func set_state(what: String):
	print("[hudControl state] ", what)
	state = what
