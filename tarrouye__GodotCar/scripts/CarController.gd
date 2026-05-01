extends CharacterBody3D

const Skidmark = preload("res://prefabs/skidmark.tscn")
const TrailRenderer = preload("res://scripts/TrailRenderer.gd")

# How fast the player moves in meters per second
@export var acceleration: float = 14
# The downward acceleration when in the air, in meters per second squared.
@export var fallAcceleration: float = 75

@export var drag: float = 0.98

@export var steerAngle: float = 20

@export var traction: float = 1

@export var maxForce: float = 15
@export var maxReverseForce: float = 5

@export var rollNode: Node3D

# Max roll in degrees
@export var maxRoll: float = 30
# How fast the roll will adjust
@export var rollFactor: float = 200.0

@export var nitroAccelMultiplier: float = 2.0
@export var nitroMaxSpeedMultiplier: float = 2.0

@export var steeringTires: Array[Node3D] = []

@export var skidSound: AudioStream
var isSkidSoundPlaying: bool = false

@export var boostSound: AudioStream
@export var boostStartSound: AudioStream
@export var boostEndSound: AudioStream
var isBoostSoundPlaying: bool = false

@export var engineSound: AudioStream
var isEngineSoundPlaying: bool = false

@export_group("CAMERA")
@export var camera_min_fov: float = 70
@export var camera_max_fov: float = 90
@export var camera_fov_adjust_rate: float = 0.05
@export var camera: Camera3D

var force := Vector3.ZERO

var roll: float = 0

var isNitroEnabled: bool = false

var emittingSkidmarks: Array[TrailRenderer] = []

func _ready():
	set_skidmarks_enabled(false)
	set_boostmarks_enabled(false)
	
func set_skidmarks_enabled(enabled: bool):
	if enabled and emittingSkidmarks.is_empty():
		# spawn 2 new skidmarks
		var skidLeft = Skidmark.instantiate()
		var skidRight = Skidmark.instantiate()
		$"Car/RootNode/Muscle 2 wheel rear left".add_child(skidLeft)
		$"Car/RootNode/Muscle 2 wheel rear right".add_child(skidRight)
		emittingSkidmarks.append_array([skidLeft, skidRight])
	elif not enabled:
		# stop emitting on the no longer used ones
		for skid in emittingSkidmarks:
			skid.emit = false
		
		emittingSkidmarks = []
	
func set_boostmarks_enabled(enabled: bool):
	$"Car/RootNode/Muscle 2 wheel rear left/BoostHost/Boostmark".emit = enabled
	$"Car/RootNode/Muscle 2 wheel rear right/BoostHost/Boostmark".emit = enabled
	
func set_skid_sound_enabled(enabled: bool):
	if enabled and not isSkidSoundPlaying:
		SoundManager.play_sound(skidSound)
		isSkidSoundPlaying = true
	elif not enabled and isSkidSoundPlaying:
		SoundManager.stop_sound(skidSound)
		isSkidSoundPlaying = false

func set_boost_sound_enabled(enabled: bool):
	if enabled and not isBoostSoundPlaying:
		SoundManager.play_sound(boostStartSound)
		SoundManager.play_sound(boostSound)
		isBoostSoundPlaying = true
	elif not enabled and isBoostSoundPlaying:
		SoundManager.stop_sound(boostSound)
		SoundManager.play_sound(boostEndSound)
		isBoostSoundPlaying = false
		
func set_engine_sound_enabled(enabled: bool):
	if enabled and not isEngineSoundPlaying:
		SoundManager.play_sound(engineSound)
		isEngineSoundPlaying = true
	elif not enabled and isEngineSoundPlaying:
		SoundManager.stop_sound(engineSound)
		isEngineSoundPlaying = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	# Nitro
	isNitroEnabled = Input.is_action_pressed("nitro") and not Input.is_action_pressed("move_backward")
	
	# Moving
	var forward := get_global_transform().basis.z
	var verticalInput := Input.get_axis("move_backward", "move_forward")
	var forceInput = forward * verticalInput * acceleration * delta
	if isNitroEnabled:
		forceInput *= nitroAccelMultiplier
	force += forceInput
	
	# Vertical Velocity
	if not is_on_floor():
		force.y = force.y - (fallAcceleration * delta)
	else:
		force.y = 0
		velocity.y = 0
		
	# Speed Limit
	var nonNitroLimit = maxForce
	if verticalInput < 0:
		nonNitroLimit = maxReverseForce
	
	# Steering
	var horizontalInput := Input.get_axis("move_right", "move_left")
	if verticalInput < 0:
		horizontalInput *= -1 # flip inputs in reverse
	var steerForce = clamp_magnitude(force, nonNitroLimit).length()
	var steerAmount = horizontalInput * steerForce * deg_to_rad(steerAngle) * delta
	rotate(Vector3.UP, steerAmount)
	
	# turn wheels
	for tire in steeringTires:
		tire.rotation.y = lerp(tire.rotation.y, steerAmount * 10, 0.1)
	
	# Drag and max speed limit
	force *= drag
	var limit = nonNitroLimit
	if isNitroEnabled:
		limit *= nitroMaxSpeedMultiplier
	force = clamp_magnitude(force, limit)
	
	# Traction
	force = lerp(force.normalized(), forward, traction * delta) * force.length()
	
	# Roll for funsies
	rollNode.rotation.z = steeringTires[0].rotation.y / 10
	
	velocity = force
	move_and_slide()
	
	# Adjust rotation to align to floor
	align_with_surface()
	
	# Skid marks
	var shouldSkid = abs(steerAmount) > 0.05
	set_skidmarks_enabled(shouldSkid)# or isNitroEnabled)
	set_skid_sound_enabled(shouldSkid)
	
	set_boostmarks_enabled(isNitroEnabled)
	set_boost_sound_enabled(isNitroEnabled)
	
	set_engine_sound_enabled(velocity.length() > 1)
	
	set_speed_camera()
	
func set_speed_camera():
	if not camera:
		return 
		
	var max_speed = maxForce * nitroMaxSpeedMultiplier
	var fov = (velocity.length() / max_speed) * (camera_max_fov - camera_min_fov) + camera_min_fov
	camera.fov = lerp(camera.fov, fov, camera_fov_adjust_rate)

func align_with_surface():
	# If either wheel is in the air, align to slope.
	if $FrontRaycast.is_colliding() or $RearRaycast.is_colliding():
		# If one wheel is in air, move it down
		var nf = $FrontRaycast.get_collision_normal() if $FrontRaycast.is_colliding() else Vector3.UP
		var nr = $RearRaycast.get_collision_normal() if $RearRaycast.is_colliding() else Vector3.UP
		var n = ((nr + nf) / 2.0).normalized()
		var xform = align_with_y(global_transform, n)
		global_transform = global_transform.interpolate_with(xform, 0.1)

# Helpers

func align_with_y(xform, new_y):
	xform.basis.y = new_y
	xform.basis.x = -xform.basis.z.cross(new_y)
	xform.basis = xform.basis.orthonormalized()
	return xform
	
func clamp_magnitude(vector: Vector3, max_length: float) -> Vector3:
	var length = vector.length()
	if length > max_length:
		return vector.normalized() * max_length
	else:
		return vector
