#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

# Status effects.
@export var currentStatusEffects: Dictionary = {
	"Bleeding": false,
	"Burning": false,
	"Electrified": false,
	"Frozen": false,
	"KOd": false,
	"Poisoned": false,
	"Stunned": false,
	"Strength Debuffed": false,
	"Intelligence Debuffed": false,
	"Wisdom Debuffed": false,
	"Agility Debuffed": false,
	"Endurance Debuffed": false
}

# Status timers.
@export var bleedTimer: Timer
@export var burnTimer: Timer
@export var electrifyTimer: Timer
@export var freezeTimer: Timer
@export var koTimer: Timer
@export var poisonTimer: Timer
@export var stunTimer: Timer
@export var strengthDebuffTimer: Timer
@export var intelligenceDebuffTimer: Timer
@export var wisdomDebuffTimer: Timer
@export var agilityDebuffTimer: Timer
@export var enduranceDebuffTimer: Timer


func apply_status_effect(which, time):
	currentStatusEffects[which] = true
	if which == "Bleeding":
		bleedTimer.wait_time = time
		bleedTimer.start()
	elif which == "Burning":
		burnTimer.wait_time = time
		burnTimer.start()
	elif which == "Electrified":
		electrifyTimer.wait_time = time
		electrifyTimer.start()
	elif which == "Frozen":
		freezeTimer.wait_time = time
		freezeTimer.start()
	elif which == "KOd":
		koTimer.wait_time = time
		koTimer.start()
	elif which == "Poisoned":
		poisonTimer.wait_time = time
		poisonTimer.start()
	elif which == "Stunned":
		stunTimer.wait_time = time
		stunTimer.start()
	elif which == "Strength Debuffed":
		strengthDebuffTimer.wait_time = time
		strengthDebuffTimer.start()
	elif which == "Intelligence Debuffed":
		intelligenceDebuffTimer.wait_time = time
		intelligenceDebuffTimer.start()
	elif which == "Wisdom Debuffed":
		wisdomDebuffTimer.wait_time = time
		wisdomDebuffTimer.start()
	elif which == "Agility Debuffed":
		agilityDebuffTimer.wait_time = time
		agilityDebuffTimer.start()
	elif which == "Endurance Debuffed":
		enduranceDebuffTimer.wait_time = time
		enduranceDebuffTimer.start()


func _on_bleed_timer_timeout():
	currentStatusEffects["Bleeding"] = false


func _on_burn_timer_timeout():
	currentStatusEffects["Burning"] = false


func _on_electrify_timer_timeout():
	currentStatusEffects["Electrified"] = false


func _on_freeze_timer_timeout():
	currentStatusEffects["Frozen"] = false


func _on_ko_timer_timeout():
	currentStatusEffects["KOd"] = false


func _on_poison_timer_timeout():
	currentStatusEffects["Poisoned"] = false


func _on_stun_timer_timeout():
	currentStatusEffects["Stunned"] = false


func _on_strength_debuff_timer_timeout():
	currentStatusEffects["Strength Debuffed"] = false


func _on_intelligence_debuff_timer_timeout():
	currentStatusEffects["Intelligence Debuffed"] = false


func _on_wisdom_debuff_timer_timeout():
	currentStatusEffects["Wisdom Debuffed"] = false


func _on_agility_debuff_timer_timeout():
	currentStatusEffects["Agility Debuffed"] = false


func _on_endurance_debuff_timer_timeout():
	currentStatusEffects["Endurance Debuffed"] = false
