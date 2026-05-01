extends Node

# Called when the node enters the scene tree for the first time.
func _ready():
	$Label.text = "FPS: 0"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$Label.text = "FPS: " + str(Engine.get_frames_per_second())
