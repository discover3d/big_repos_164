#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Components.
@export var playerCore: Node
@export var equipmentCore: Node
@export var animatorCore: Node
@export var sfxCore: Node
@export var inputCore: Node
@export var worldHandle: Node
@export var cutsceneCore: Node
@export var mainframeControl: Control
@export var hudControl: Control
var inputMode: String

# Scenes.
@export var mother: PackedScene

# Cutscenes.
@export var cutscene001: PackedScene


func refresh_ranged_weapon():
	for child in equipmentCore.rangedWeaponHandle.get_children():
		equipmentCore.rangedWeaponHandle.remove_child(child)
		child.queue_free()
	var cmp = SaveData.currentRangedWeapon.instantiate()
	equipmentCore.rangedWeaponHandle.add_child(cmp)


func refresh_melee_weapon():
	for child in equipmentCore.meleeWeaponHandle.get_children():
		equipmentCore.meleeWeaponHandle.remove_child(child)
		child.queue_free()
	var cmp = SaveData.currentMeleeWeapon.instantiate()
	equipmentCore.meleeWeaponHandle.add_child(cmp)


func refresh_accessory_1():
	for child in equipmentCore.accessory1Handle.get_children():
		equipmentCore.accessory1Handle.remove_child(child)
		child.queue_free()
	var cmp = SaveData.currentAccessory1.instantiate()
	equipmentCore.accessory1Handle.add_child(cmp)


func refresh_accessory_2():
	for child in equipmentCore.accessory2Handle.get_children():
		equipmentCore.accessory2Handle.remove_child(child)
		child.queue_free()
	var cmp = SaveData.currentAccessory2.instantiate()
	equipmentCore.accessory2Handle.add_child(cmp)
