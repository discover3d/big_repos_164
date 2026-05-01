#	Written by tastyPeach
#	for the game,
#	SUB9.

extends Node

class_name Zone

# Components.
@export var zoneControl: Control
@export var foreground: TextureRect
@export var foregroundAnimation: String
@export var foregroundTiming: float
@export var foregroundBlink: float
@export var foregroundTextures: Array[Texture]
@export var background: TextureRect
@export var backgroundAnimator: AnimationPlayer

# Counters.
var foregroundCounter: int = 1


func _ready():
	if foregroundAnimation == "Continuous":
		var continuousTimer = Timer.new()
		continuousTimer.wait_time = foregroundTiming
		continuousTimer.connect("timeout", _on_continuous_timer_timeout)
		add_child(continuousTimer)
		continuousTimer.start()
	elif foregroundAnimation == "Blink":
		var squintTimer = Timer.new()
		squintTimer.wait_time = foregroundTiming
		squintTimer.connect("timeout", _on_squint_timer_timeout)
		add_child(squintTimer)
		squintTimer.start()


func _on_continuous_timer_timeout():
	foreground.texture = foregroundTextures[foregroundCounter]
	foregroundCounter = (foregroundCounter + 1) % foregroundTextures.size()


func _on_squint_timer_timeout():
	foreground.texture = foregroundTextures[foregroundCounter]
	foregroundCounter = (foregroundCounter + 1) % foregroundTextures.size()
	await get_tree().create_timer(foregroundBlink).timeout
	foreground.texture = foregroundTextures[foregroundCounter]
	foregroundCounter = (foregroundCounter + 1) % foregroundTextures.size()
