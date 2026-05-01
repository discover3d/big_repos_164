extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.text = ""

	self.text += "OS: " + OS.get_name() + "\n"
	self.text += "Distro: " + OS.get_distribution_name() + "\n"
	self.text += "CPU: " + OS.get_processor_name() + "\n"
	self.text += "GPU: " + RenderingServer.get_rendering_device().get_device_name() + "\n"
	
	if _is_steam_deck():
		self.text += "Nice Steam Deck :)"


func _is_steam_deck() -> bool:
	return RenderingServer.get_rendering_device().get_device_name().contains("RADV VANGOGH")\
		or OS.get_processor_name().contains("AMD CUSTOM APU 0405")
