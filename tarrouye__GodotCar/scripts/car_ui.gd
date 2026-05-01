extends Node

@export var camera: Camera3D

# Called when the node enters the scene tree for the first time.
func _ready():
	set_stats_label(0, Vector3.UP, false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var car = get_node("/root/Main/Player")
	if car: 
		set_stats_label(car.velocity.length(), car.global_rotation_degrees, car.isNitroEnabled)

func set_stats_label(velocity: float, orientation: Vector3, isNitroEnabled: bool):
	var nitroStatusText = "Enabled" if isNitroEnabled else "Disabled"
	var orientationText = "(" + ", ".join([orientation.x, orientation.y, orientation.z].map(roundTo2Dec)) + ")\n"
	var velocityText = str(snapped(velocity, 0.01)) + " u/s\n"
	var cameraFOV = camera.fov
	
	$StatsLabel.text = "Velocity: " + velocityText + "Orientation: " + orientationText + "Nitro: " + nitroStatusText + "\nFOV: " + str(snapped(cameraFOV, 0.01))

func roundTo2Dec(val):
	return snapped(val, 0.01)
