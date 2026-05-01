#	Written by tastyPeach
#	for the game,
#	SUB9.

extends LimiterCutscene


func _ready():
	film = {
		"1": {"Location": "HUD", "Subject": "SUB9", "Contents": "snooty"},
		"2": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Oh, so you're [b][shake]that[/shake][/b] type..."},
		"3": {"Location": "HUD", "Subject": "SUB9", "Contents": "talking"},
		"4": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Based on your decision, you've unlocked the following starting equipment: [b]Shotgun[/b], [b]Baseball Bat[/b], [b]Paraphernalia[/b], & [b]Explosives Kit[/b]. Let's take a look at your new stuff."},
		"5": {"Location": "HUD", "Subject": "Equipment Data", "Contents": "Shotgun"},
		"6": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "[b]Ranged weapons[/b] take up one of your two weapon slots. You must unlock the remaining two abilities for each piece of equipment by increasing its level to three. You'll learn how to do this later on, when you unlock your first upgrade."},
		"7": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "The [b]attribute scores[/b] at the top represent this weapon's affiliation at a glance. The pulsing numbers in the back will show you the modifiers for each ability. All of these values are displayed as percentages."},
		"8": {"Location": "HUD", "Subject": "SUB9", "Contents": "idle"},
		"9": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "I hope you're getting all this. There will be a test later."},
		"10": {"Location": "HUD", "Subject": "Equipment Data", "Contents": "Baseball Bat"},
		"11": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "[b]Melee weapons[/b] function in much the same way as ranged weapons. In fact, all of your equipment will follow this same logic."},
		"12": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "There are three ability types: cooldown abilities ([color=#a6e3a1]green[/color]) do not consume any resources, consumable abilities ([color=#cdd6f4]white[/color]) require specific consumables to use, and chaos abilities ([color=#f38ba8]red[/color]) consume chaos, which is generated in battle."},
		"13": {"Location": "HUD", "Subject": "SUB9", "Contents": "chaos"},
		"14": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Cause [b]chaos[/b] to attract [color=#89dceb]Mother[/color]'s attention. Chaos abilities tend to be the most powerful, but chaos can also be used to retry an encounter should you die."},
		"15": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "This costs [b]33[/b] chaos (the maximum value is [b]99[/b]), so you might want to take this into consideration during battle. If you don't have enough chaos, you'll have to start over from the last checkpoint."},
		"16": {"Location": "HUD", "Subject": "Equipment Data", "Contents": "Paraphernalia"},
		"17": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Besides your two weapons, you can also equip two [b]accessories[/b]. These tend to focus more on defensive or support abilities, but vary wildly."},
		"18": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "This isn't always the case, however--some accessories have offensive abilities, just like weapons."},
		"19": {"Location": "HUD", "Subject": "SUB9", "Contents": "idle"},
		"20": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "Make sure you're paying attention to those attribute modifiers. You'll want to use equipment that takes good advantage of your character's current attribute scores."},
		"21": {"Location": "HUD", "Subject": "Equipment Data", "Contents": "Explosives Kit"},
		"22": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "To summarize, you have one ranged weapon slot, one melee weapon slot, and two accessory slots."},
		"23": {"Location": "Dialogue Update", "Subject": "SUB9", "Contents": "You'll only be able to change your attributes and equipment at specific checkpoints in the game, so take your time and choose wisely whenever you're afforded the opportunity."},
	}
	connect_to_canvas_control()
	mainframe.cutsceneCore.feed_film(film)
