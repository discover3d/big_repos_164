extends Node

@export var gameTheme: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready():
	SoundManager.play_music_at_volume(gameTheme, 1.0)
	SoundManager.set_music_volume(1.0)
	SoundManager.set_sound_volume(0.1)
	set_build_label()

func set_build_label():
	var name = "Untitled Project"
	var build = "v0.0.1"
	var date = get_date_text()
	$BuildLabel.text = " | ".join([name, build, date])
	
func get_date_text():
	var systemTime = Time.get_datetime_dict_from_system()
	var current_date = "%02d-%02d-%02d" % [systemTime.year, systemTime.month, systemTime.day]
	return current_date
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	set_time_label()
	
	# screen shake on nitro activate
	if Input.is_action_just_pressed("nitro"):
		$PhantomCamera3D.add_trauma(5.0)
	
func set_time_label():
	var systemTime = Time.get_time_dict_from_system()
	var timeLabel = "%02d:%02d:%02d" % [systemTime.hour, systemTime.minute, systemTime.second]
	$ClockLabel.text = timeLabel
