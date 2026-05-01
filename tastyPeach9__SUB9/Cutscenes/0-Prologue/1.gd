#	Written by tastyPeach
#	for the game,
#	SUB9.

extends SelectionCutscene


func get_reward():
	if answer == "Warrior":
		SaveData.currentAttributes["Strength"] += 2
		SaveData.currentAttributes["Agility"] += 1
		SaveData.currentAttributes["Endurance"] += 1
		SaveData.unlockedRangedWeapons["Shotgun"] = true
		SaveData.unlockedMeleeWeapons["Baseball Bat"] = true
		SaveData.unlockedAccessories["Paraphernalia"] = true
		SaveData.unlockedAccessories["Explosives Kit"] = true
		SaveData.currentConsumables["Shotgun Shells"] += 25
		SaveData.currentConsumables["Molotov Kits"] += 5
		SaveData.currentRangedWeapon = mainframe.equipmentCore.shotgun
		SaveData.currentMeleeWeapon = mainframe.equipmentCore.baseballBat
		SaveData.currentAccessory1 = mainframe.equipmentCore.paraphernalia
		SaveData.currentAccessory2 = mainframe.equipmentCore.explosivesKit
	elif answer == "Rogue":
		SaveData.currentAttributes["Agility"] += 2
		SaveData.currentAttributes["Intelligence"] += 1
		SaveData.currentAttributes["Endurance"] += 1
		SaveData.unlockedRangedWeapons["Ranger's Bow"] = true
		SaveData.unlockedMeleeWeapons["Twin Daggers"] = true
		SaveData.unlockedAccessories["Survival Kit"] = true
		SaveData.unlockedAccessories["Traveler's Talisman"] = true
		SaveData.currentConsumables["Arrows"] += 50
		SaveData.currentConsumables["Rags"] += 5
		SaveData.currentRangedWeapon = mainframe.equipmentCore.rangersBow
		SaveData.currentMeleeWeapon = mainframe.equipmentCore.twinDaggers
		SaveData.currentAccessory1 = mainframe.equipmentCore.survivalKit
		SaveData.currentAccessory2 = mainframe.equipmentCore.travelersTalisman
	elif answer == "Mage":
		SaveData.currentAttributes["Wisdom"] += 2
		SaveData.currentAttributes["Intelligence"] += 1
		SaveData.currentAttributes["Agility"] += 1
		SaveData.unlockedRangedWeapons["Wanderer's Staff"] = true
		SaveData.unlockedMeleeWeapons["Tamer's Whip"] = true
		SaveData.unlockedAccessories["Alchemist's Kit"] = true
		SaveData.unlockedAccessories["Dusty Gimoire"] = true
		SaveData.currentConsumables["Deathsmell Flowers"] += 5
		SaveData.currentRangedWeapon = mainframe.equipmentCore.wanderersStaff
		SaveData.currentMeleeWeapon = mainframe.equipmentCore.tamersWhip
		SaveData.currentAccessory1 = mainframe.equipmentCore.alchemistsKit
		SaveData.currentAccessory2 = mainframe.equipmentCore.dustyGrimoire
	mainframe.refresh_ranged_weapon()
	mainframe.refresh_melee_weapon()
	mainframe.refresh_accessory_1()
	mainframe.refresh_accessory_2()


func _ready():
	film = {
		"1": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Oh... Hey."},
		"2": {"Location": "HUD", "Subject": "SUB9", "Contents": "searching"},
		"3": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "..."},
		"4": {"Location": "HUD", "Subject": "SUB9", "Contents": "idle"},
		"5": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "I don't have a profile for you. This must be your first time."},
		"6": {"Location": "HUD", "Subject": "SUB9", "Contents": "thinking"},
		"7": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Let's see..."},
		"8": {"Location": "HUD", "Subject": "SUB9", "Contents": "idle"},
		"9": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Every hero needs an origin story, but who has time for all that?"},
		"10": {"Location": "HUD", "Subject": "SUB9", "Contents": "talking"},
		"11": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Which option would you say best describes your origin story?"},
		"12": {"Location": "Mainframe", "Subject": "Three Selection", "Contents": "dummy"},
	}
	connect_to_canvas_control()
	set_selection_data()
	mainframe.cutsceneCore.feed_film(film)
	mainframe.cutsceneCore.start_dialogue_timer()
